#--------------------------------------------------------------
# Development Environment - Main Configuration
#--------------------------------------------------------------

terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }

  # Backend configuration (uncomment และแก้ไขตามต้องการ)
  # backend "s3" {
  #   bucket = "your-terraform-state-bucket"
  #   key    = "dev/vpc/terraform.tfstate"
  #   region = "ap-southeast-1"
  # }
}

#--------------------------------------------------------------
# Provider Configuration
#--------------------------------------------------------------

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}

#--------------------------------------------------------------
# VPC Module
#--------------------------------------------------------------

module "vpc" {
  source = "../../modules/vpc"

  vpc_name    = var.vpc_name
  vpc_cidr    = var.vpc_cidr
  environment = var.environment

  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs

  enable_nat_gateway = var.enable_nat_gateway
  single_nat_gateway = var.single_nat_gateway

  tags = var.tags
}

#--------------------------------------------------------------
# EC2 Module (Optional - uncomment to use)
#--------------------------------------------------------------

module "ec2" {
  source = "../../modules/ec2"

  # ถ้าไม่ต้องการสร้าง EC2 ให้ set count = 0
  count = var.create_ec2 ? 1 : 0

  name        = var.ec2_name
  environment = var.environment
  vpc_id      = module.vpc.vpc_id
  subnet_ids  = var.ec2_use_public_subnet ? module.vpc.public_subnet_ids : module.vpc.private_subnet_ids

  instance_type       = var.ec2_instance_type
  instance_count      = var.ec2_instance_count
  associate_public_ip = var.ec2_use_public_subnet

  # IAM & SSM
  create_iam_role = var.ec2_create_iam_role
  enable_ssm      = var.ec2_enable_ssm

  # Security Group Rules
  ingress_rules = var.ec2_ingress_rules

  tags = var.tags
}

