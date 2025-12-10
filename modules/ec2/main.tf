#--------------------------------------------------------------
# EC2 Module - Main Configuration
# สร้าง EC2 Instance พร้อม Security Group
#--------------------------------------------------------------

#--------------------------------------------------------------
# Security Group
#--------------------------------------------------------------
resource "aws_security_group" "this" {
  name        = "${var.name}-sg"
  description = "Security group for ${var.name}"
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = var.ingress_rules
    content {
      description     = ingress.value.description
      from_port       = ingress.value.from_port
      to_port         = ingress.value.to_port
      protocol        = ingress.value.protocol
      cidr_blocks     = lookup(ingress.value, "cidr_blocks", null)
      security_groups = lookup(ingress.value, "security_groups", null)
    }
  }

  dynamic "egress" {
    for_each = var.egress_rules
    content {
      description     = egress.value.description
      from_port       = egress.value.from_port
      to_port         = egress.value.to_port
      protocol        = egress.value.protocol
      cidr_blocks     = lookup(egress.value, "cidr_blocks", null)
      security_groups = lookup(egress.value, "security_groups", null)
    }
  }

  tags = merge(
    var.tags,
    {
      Name        = "${var.name}-sg"
      Environment = var.environment
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

#--------------------------------------------------------------
# IAM Instance Profile (Optional)
#--------------------------------------------------------------
resource "aws_iam_role" "this" {
  count = var.create_iam_role ? 1 : 0

  name = "${var.name}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = merge(
    var.tags,
    {
      Name        = "${var.name}-role"
      Environment = var.environment
    }
  )
}

resource "aws_iam_role_policy_attachment" "ssm" {
  count = var.create_iam_role && var.enable_ssm ? 1 : 0

  role       = aws_iam_role.this[0].name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "this" {
  count = var.create_iam_role ? 1 : 0

  name = "${var.name}-profile"
  role = aws_iam_role.this[0].name

  tags = merge(
    var.tags,
    {
      Name        = "${var.name}-profile"
      Environment = var.environment
    }
  )
}

#--------------------------------------------------------------
# EC2 Instance
#--------------------------------------------------------------
resource "aws_instance" "this" {
  count = var.instance_count

  ami           = var.ami_id != "" ? var.ami_id : data.aws_ami.amazon_linux_2.id
  instance_type = var.instance_type

  subnet_id                   = var.subnet_ids[count.index % length(var.subnet_ids)]
  vpc_security_group_ids      = [aws_security_group.this.id]
  associate_public_ip_address = var.associate_public_ip

  iam_instance_profile = var.create_iam_role ? aws_iam_instance_profile.this[0].name : var.iam_instance_profile

  key_name = var.key_name

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = var.root_volume_type
    delete_on_termination = var.delete_root_volume_on_termination
    encrypted             = var.encrypt_root_volume

    tags = merge(
      var.tags,
      {
        Name        = "${var.name}-root-${count.index + 1}"
        Environment = var.environment
      }
    )
  }

  # Additional EBS Volumes
  dynamic "ebs_block_device" {
    for_each = var.ebs_volumes
    content {
      device_name           = ebs_block_device.value.device_name
      volume_size           = ebs_block_device.value.volume_size
      volume_type           = lookup(ebs_block_device.value, "volume_type", "gp3")
      iops                  = lookup(ebs_block_device.value, "iops", null)
      throughput            = lookup(ebs_block_device.value, "throughput", null)
      encrypted             = lookup(ebs_block_device.value, "encrypted", true)
      delete_on_termination = lookup(ebs_block_device.value, "delete_on_termination", true)

      tags = merge(
        var.tags,
        {
          Name        = "${var.name}-${ebs_block_device.value.device_name}-${count.index + 1}"
          Environment = var.environment
        }
      )
    }
  }

  user_data = var.user_data

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = var.require_imdsv2 ? "required" : "optional"
    http_put_response_hop_limit = 1
  }

  tags = merge(
    var.tags,
    {
      Name        = var.instance_count > 1 ? "${var.name}-${count.index + 1}" : var.name
      Environment = var.environment
    }
  )

  lifecycle {
    ignore_changes = [ami]
  }
}

#--------------------------------------------------------------
# Data Source - Amazon Linux 2 AMI
#--------------------------------------------------------------
data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
