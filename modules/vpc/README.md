# VPC Module

Terraform module สำหรับสร้าง AWS VPC พร้อม Subnets, Internet Gateway, NAT Gateway และ Route Tables

## Usage

```hcl
module "vpc" {
  source = "../../modules/vpc"

  vpc_name    = "my-vpc"
  vpc_cidr    = "10.0.0.0/16"
  environment = "dev"

  availability_zones   = ["ap-southeast-1a", "ap-southeast-1b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.10.0/24", "10.0.20.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = true

  tags = {
    Project = "my-project"
  }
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
| vpc_name | ชื่อของ VPC | `string` | - | ✅ |
| vpc_cidr | CIDR block สำหรับ VPC | `string` | - | ✅ |
| environment | ชื่อ environment | `string` | - | ✅ |
| availability_zones | รายการ AZs | `list(string)` | - | ✅ |
| public_subnet_cidrs | CIDR สำหรับ public subnets | `list(string)` | `[]` | ❌ |
| private_subnet_cidrs | CIDR สำหรับ private subnets | `list(string)` | `[]` | ❌ |
| enable_nat_gateway | เปิดใช้ NAT Gateway | `bool` | `false` | ❌ |
| single_nat_gateway | ใช้ NAT ตัวเดียว (ประหยัด) | `bool` | `true` | ❌ |
| enable_dns_hostnames | เปิด DNS hostnames | `bool` | `true` | ❌ |
| enable_dns_support | เปิด DNS support | `bool` | `true` | ❌ |
| tags | Tags เพิ่มเติม | `map(string)` | `{}` | ❌ |

## Outputs

| Name | Description |
|------|-------------|
| vpc_id | ID ของ VPC |
| vpc_cidr_block | CIDR block ของ VPC |
| public_subnet_ids | IDs ของ public subnets |
| private_subnet_ids | IDs ของ private subnets |
| internet_gateway_id | ID ของ Internet Gateway |
| nat_gateway_ids | IDs ของ NAT Gateways |
| nat_gateway_public_ips | Public IPs ของ NAT Gateways |
