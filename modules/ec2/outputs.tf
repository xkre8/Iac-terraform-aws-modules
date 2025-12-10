#--------------------------------------------------------------
# EC2 Module - Outputs
#--------------------------------------------------------------

#--------------------------------------------------------------
# Instance Outputs
#--------------------------------------------------------------

output "instance_ids" {
  description = "รายการ IDs ของ EC2 instances"
  value       = aws_instance.this[*].id
}

output "instance_arns" {
  description = "รายการ ARNs ของ EC2 instances"
  value       = aws_instance.this[*].arn
}

output "private_ips" {
  description = "รายการ Private IPs ของ EC2 instances"
  value       = aws_instance.this[*].private_ip
}

output "public_ips" {
  description = "รายการ Public IPs ของ EC2 instances"
  value       = aws_instance.this[*].public_ip
}

output "private_dns" {
  description = "รายการ Private DNS ของ EC2 instances"
  value       = aws_instance.this[*].private_dns
}

output "public_dns" {
  description = "รายการ Public DNS ของ EC2 instances"
  value       = aws_instance.this[*].public_dns
}

#--------------------------------------------------------------
# Security Group Outputs
#--------------------------------------------------------------

output "security_group_id" {
  description = "ID ของ Security Group"
  value       = aws_security_group.this.id
}

output "security_group_arn" {
  description = "ARN ของ Security Group"
  value       = aws_security_group.this.arn
}

#--------------------------------------------------------------
# IAM Outputs
#--------------------------------------------------------------

output "iam_role_arn" {
  description = "ARN ของ IAM Role (ถ้าสร้าง)"
  value       = var.create_iam_role ? aws_iam_role.this[0].arn : null
}

output "iam_role_name" {
  description = "ชื่อ IAM Role (ถ้าสร้าง)"
  value       = var.create_iam_role ? aws_iam_role.this[0].name : null
}

output "instance_profile_arn" {
  description = "ARN ของ Instance Profile (ถ้าสร้าง)"
  value       = var.create_iam_role ? aws_iam_instance_profile.this[0].arn : null
}

#--------------------------------------------------------------
# AMI Output
#--------------------------------------------------------------

output "ami_id" {
  description = "AMI ID ที่ใช้"
  value       = var.ami_id != "" ? var.ami_id : data.aws_ami.amazon_linux_2.id
}
