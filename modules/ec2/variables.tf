#--------------------------------------------------------------
# EC2 Module - Input Variables
#--------------------------------------------------------------

#--------------------------------------------------------------
# Required Variables
#--------------------------------------------------------------

variable "name" {
  description = "ชื่อของ EC2 instance"
  type        = string
}

variable "environment" {
  description = "ชื่อ environment (เช่น dev, staging, prod)"
  type        = string
}

variable "vpc_id" {
  description = "ID ของ VPC"
  type        = string
}

variable "subnet_ids" {
  description = "รายการ Subnet IDs สำหรับ EC2"
  type        = list(string)
}

#--------------------------------------------------------------
# Instance Variables
#--------------------------------------------------------------

variable "instance_type" {
  description = "ประเภท EC2 instance"
  type        = string
  default     = "t3.micro"
}

variable "instance_count" {
  description = "จำนวน instances ที่ต้องการสร้าง"
  type        = number
  default     = 1
}

variable "ami_id" {
  description = "AMI ID (ถ้าไม่ระบุจะใช้ Amazon Linux 2)"
  type        = string
  default     = ""
}

variable "key_name" {
  description = "ชื่อ Key Pair สำหรับ SSH"
  type        = string
  default     = null
}

variable "associate_public_ip" {
  description = "กำหนด public IP ให้ instance"
  type        = bool
  default     = false
}

variable "user_data" {
  description = "User data script"
  type        = string
  default     = null
}

#--------------------------------------------------------------
# Storage Variables
#--------------------------------------------------------------

variable "root_volume_size" {
  description = "ขนาด root volume (GB)"
  type        = number
  default     = 20
}

variable "root_volume_type" {
  description = "ประเภท root volume"
  type        = string
  default     = "gp3"
}

variable "delete_root_volume_on_termination" {
  description = "ลบ root volume เมื่อ terminate instance"
  type        = bool
  default     = true
}

variable "encrypt_root_volume" {
  description = "เข้ารหัส root volume"
  type        = bool
  default     = true
}

#--------------------------------------------------------------
# Additional EBS Volumes
#--------------------------------------------------------------

variable "ebs_volumes" {
  description = "รายการ EBS volumes เพิ่มเติม"
  type = list(object({
    device_name           = string # เช่น /dev/sdb, /dev/sdc
    volume_size           = number # ขนาด GB
    volume_type           = optional(string, "gp3")
    iops                  = optional(number)
    throughput            = optional(number)
    encrypted             = optional(bool, true)
    delete_on_termination = optional(bool, true)
  }))
  default = []
}

#--------------------------------------------------------------
# Security Group Variables
#--------------------------------------------------------------

variable "ingress_rules" {
  description = "รายการ ingress rules สำหรับ security group"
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

variable "egress_rules" {
  description = "รายการ egress rules สำหรับ security group"
  type = list(object({
    description     = string
    from_port       = number
    to_port         = number
    protocol        = string
    cidr_blocks     = optional(list(string))
    security_groups = optional(list(string))
  }))
  default = [
    {
      description = "Allow all outbound"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}

#--------------------------------------------------------------
# IAM Variables
#--------------------------------------------------------------

variable "create_iam_role" {
  description = "สร้าง IAM role สำหรับ instance"
  type        = bool
  default     = false
}

variable "enable_ssm" {
  description = "เปิดใช้งาน SSM Session Manager"
  type        = bool
  default     = true
}

variable "iam_instance_profile" {
  description = "ชื่อ IAM instance profile (ถ้าไม่สร้างใหม่)"
  type        = string
  default     = null
}

#--------------------------------------------------------------
# Security Variables
#--------------------------------------------------------------

variable "require_imdsv2" {
  description = "บังคับใช้ IMDSv2"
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
