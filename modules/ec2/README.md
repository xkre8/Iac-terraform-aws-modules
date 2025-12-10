# EC2 Module

Terraform module สำหรับสร้าง AWS EC2 Instance พร้อม Security Group และ IAM Role

## Usage

### Basic Usage

```hcl
module "ec2" {
  source = "../../modules/ec2"

  name        = "my-server"
  environment = "dev"
  vpc_id      = module.vpc.vpc_id
  subnet_ids  = module.vpc.private_subnet_ids

  instance_type = "t3.micro"

  ingress_rules = [
    {
      description = "SSH"
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["10.0.0.0/16"]
    }
  ]
}
```

### With SSM Access (No SSH Key needed)

```hcl
module "ec2" {
  source = "../../modules/ec2"

  name        = "my-server"
  environment = "dev"
  vpc_id      = module.vpc.vpc_id
  subnet_ids  = module.vpc.private_subnet_ids

  create_iam_role = true
  enable_ssm      = true
}
```

### Web Server with User Data

```hcl
module "web" {
  source = "../../modules/ec2"

  name           = "web-server"
  environment    = "dev"
  vpc_id         = module.vpc.vpc_id
  subnet_ids     = module.vpc.public_subnet_ids
  instance_count = 2

  instance_type       = "t3.small"
  associate_public_ip = true

  ingress_rules = [
    {
      description = "HTTP"
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      description = "HTTPS"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]

  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl start httpd
    systemctl enable httpd
  EOF
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| aws | >= 4.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | ชื่อ EC2 instance | `string` | - | ✅ |
| environment | ชื่อ environment | `string` | - | ✅ |
| vpc_id | ID ของ VPC | `string` | - | ✅ |
| subnet_ids | รายการ Subnet IDs | `list(string)` | - | ✅ |
| instance_type | ประเภท instance | `string` | `t3.micro` | ❌ |
| instance_count | จำนวน instances | `number` | `1` | ❌ |
| ami_id | AMI ID | `string` | Amazon Linux 2 | ❌ |
| key_name | Key Pair name | `string` | `null` | ❌ |
| associate_public_ip | กำหนด public IP | `bool` | `false` | ❌ |
| root_volume_size | ขนาด root volume (GB) | `number` | `20` | ❌ |
| create_iam_role | สร้าง IAM role | `bool` | `false` | ❌ |
| enable_ssm | เปิด SSM access | `bool` | `true` | ❌ |
| require_imdsv2 | บังคับ IMDSv2 | `bool` | `true` | ❌ |
| ingress_rules | Security group ingress | `list(object)` | `[]` | ❌ |
| egress_rules | Security group egress | `list(object)` | All outbound | ❌ |

## Outputs

| Name | Description |
|------|-------------|
| instance_ids | IDs ของ EC2 instances |
| private_ips | Private IPs ของ instances |
| public_ips | Public IPs ของ instances |
| security_group_id | ID ของ Security Group |
| iam_role_arn | ARN ของ IAM Role |
