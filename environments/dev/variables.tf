#--------------------------------------------------------------
# Development Environment - Variables
#--------------------------------------------------------------

variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "ap-southeast-1"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "vpc_name" {
  description = "ชื่อของ VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block สำหรับ VPC"
  type        = string
}

variable "availability_zones" {
  description = "รายการ Availability Zones"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks สำหรับ public subnets"
  type        = list(string)
  default     = []
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks สำหรับ private subnets"
  type        = list(string)
  default     = []
}

variable "enable_nat_gateway" {
  description = "เปิดใช้งาน NAT Gateway"
  type        = bool
  default     = false
}

variable "single_nat_gateway" {
  description = "ใช้ NAT Gateway ตัวเดียว"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags เพิ่มเติม"
  type        = map(string)
  default     = {}
}

#--------------------------------------------------------------
# EC2 Variables
#--------------------------------------------------------------

variable "create_ec2" {
  description = "สร้าง EC2 instance หรือไม่"
  type        = bool
  default     = false
}

variable "ec2_name" {
  description = "ชื่อ EC2 instance"
  type        = string
  default     = "dev-server"
}

variable "ec2_instance_type" {
  description = "ประเภท EC2 instance"
  type        = string
  default     = "t3.micro"
}

variable "ec2_instance_count" {
  description = "จำนวน EC2 instances"
  type        = number
  default     = 1
}

variable "ec2_use_public_subnet" {
  description = "ใช้ public subnet (true) หรือ private subnet (false)"
  type        = bool
  default     = false
}

variable "ec2_create_iam_role" {
  description = "สร้าง IAM role สำหรับ EC2"
  type        = bool
  default     = true
}

variable "ec2_enable_ssm" {
  description = "เปิดใช้งาน SSM Session Manager"
  type        = bool
  default     = true
}

variable "ec2_ingress_rules" {
  description = "Security group ingress rules"
  type = list(object({
    description     = string
    from_port       = number
    to_port         = number
    protocol        = string
    cidr_blocks     = optional(list(string))
    security_groups = optional(list(string))
  }))
  default = []
}

