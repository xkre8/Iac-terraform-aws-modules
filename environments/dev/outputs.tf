#--------------------------------------------------------------
# Development Environment - Outputs
#--------------------------------------------------------------

output "vpc_id" {
  description = "ID ของ VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr_block" {
  description = "CIDR block ของ VPC"
  value       = module.vpc.vpc_cidr_block
}

output "public_subnet_ids" {
  description = "IDs ของ public subnets"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs ของ private subnets"
  value       = module.vpc.private_subnet_ids
}

output "internet_gateway_id" {
  description = "ID ของ Internet Gateway"
  value       = module.vpc.internet_gateway_id
}

output "nat_gateway_ids" {
  description = "IDs ของ NAT Gateways"
  value       = module.vpc.nat_gateway_ids
}

output "nat_gateway_public_ips" {
  description = "Public IPs ของ NAT Gateways"
  value       = module.vpc.nat_gateway_public_ips
}

#--------------------------------------------------------------
# EC2 Outputs
#--------------------------------------------------------------

output "ec2_instance_ids" {
  description = "IDs ของ EC2 instances"
  value       = var.create_ec2 ? module.ec2[0].instance_ids : []
}

output "ec2_private_ips" {
  description = "Private IPs ของ EC2 instances"
  value       = var.create_ec2 ? module.ec2[0].private_ips : []
}

output "ec2_public_ips" {
  description = "Public IPs ของ EC2 instances"
  value       = var.create_ec2 ? module.ec2[0].public_ips : []
}

output "ec2_security_group_id" {
  description = "Security Group ID ของ EC2"
  value       = var.create_ec2 ? module.ec2[0].security_group_id : null
}

