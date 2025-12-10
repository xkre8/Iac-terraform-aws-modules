#--------------------------------------------------------------
# VPC Module - Outputs
#--------------------------------------------------------------

#--------------------------------------------------------------
# VPC Outputs
#--------------------------------------------------------------

output "vpc_id" {
  description = "ID ของ VPC"
  value       = aws_vpc.this.id
}

output "vpc_cidr_block" {
  description = "CIDR block ของ VPC"
  value       = aws_vpc.this.cidr_block
}

output "vpc_arn" {
  description = "ARN ของ VPC"
  value       = aws_vpc.this.arn
}

#--------------------------------------------------------------
# Subnet Outputs
#--------------------------------------------------------------

output "public_subnet_ids" {
  description = "รายการ IDs ของ public subnets"
  value       = aws_subnet.public[*].id
}

output "public_subnet_cidrs" {
  description = "รายการ CIDR blocks ของ public subnets"
  value       = aws_subnet.public[*].cidr_block
}

output "private_subnet_ids" {
  description = "รายการ IDs ของ private subnets"
  value       = aws_subnet.private[*].id
}

output "private_subnet_cidrs" {
  description = "รายการ CIDR blocks ของ private subnets"
  value       = aws_subnet.private[*].cidr_block
}

#--------------------------------------------------------------
# Gateway Outputs
#--------------------------------------------------------------

output "internet_gateway_id" {
  description = "ID ของ Internet Gateway"
  value       = aws_internet_gateway.this.id
}

output "nat_gateway_ids" {
  description = "รายการ IDs ของ NAT Gateways"
  value       = aws_nat_gateway.this[*].id
}

output "nat_gateway_public_ips" {
  description = "รายการ Public IPs ของ NAT Gateways"
  value       = aws_eip.nat[*].public_ip
}

#--------------------------------------------------------------
# Route Table Outputs
#--------------------------------------------------------------

output "public_route_table_id" {
  description = "ID ของ public route table"
  value       = aws_route_table.public.id
}

output "private_route_table_ids" {
  description = "รายการ IDs ของ private route tables"
  value       = aws_route_table.private[*].id
}

#--------------------------------------------------------------
# Availability Zone Outputs
#--------------------------------------------------------------

output "availability_zones" {
  description = "รายการ Availability Zones ที่ใช้"
  value       = var.availability_zones
}
