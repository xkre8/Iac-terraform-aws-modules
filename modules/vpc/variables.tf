#--------------------------------------------------------------
# VPC Module - Input Variables
#--------------------------------------------------------------

#--------------------------------------------------------------
# Required Variables
#--------------------------------------------------------------

variable "vpc_name" {
  description = "ชื่อของ VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block สำหรับ VPC (เช่น 10.0.0.0/16)"
  type        = string

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr ต้องเป็น CIDR block ที่ถูกต้อง"
  }
}

variable "environment" {
  description = "ชื่อ environment (เช่น dev, staging, prod)"
  type        = string
}

variable "availability_zones" {
  description = "รายการ Availability Zones ที่จะใช้"
  type        = list(string)
}

#--------------------------------------------------------------
# Subnet Variables
#--------------------------------------------------------------

variable "public_subnet_cidrs" {
  description = "รายการ CIDR blocks สำหรับ public subnets"
  type        = list(string)
  default     = []
}

variable "private_subnet_cidrs" {
  description = "รายการ CIDR blocks สำหรับ private subnets"
  type        = list(string)
  default     = []
}

#--------------------------------------------------------------
# NAT Gateway Variables
#--------------------------------------------------------------

variable "enable_nat_gateway" {
  description = "เปิดใช้งาน NAT Gateway หรือไม่"
  type        = bool
  default     = false
}

variable "single_nat_gateway" {
  description = "ใช้ NAT Gateway ตัวเดียวสำหรับทุก AZ (ประหยัดค่าใช้จ่าย)"
  type        = bool
  default     = true
}

#--------------------------------------------------------------
# DNS Variables
#--------------------------------------------------------------

variable "enable_dns_hostnames" {
  description = "เปิดใช้งาน DNS hostnames ใน VPC"
  type        = bool
  default     = true
}

variable "enable_dns_support" {
  description = "เปิดใช้งาน DNS support ใน VPC"
  type        = bool
  default     = true
}

#--------------------------------------------------------------
# Tags
#--------------------------------------------------------------

variable "tags" {
  description = "Tags เพิ่มเติมสำหรับ resources ทั้งหมด"
  type        = map(string)
  default     = {}
}
