# Terraform AWS Infrastructure

โครงสร้าง Terraform แบบ Modular สำหรับ AWS Infrastructure

## 📁 โครงสร้างโปรเจค

```
.
├── modules/                 # Reusable modules
│   └── vpc/                 # VPC Module
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── README.md
│
└── environments/            # Environment configurations
    └── dev/
        ├── main.tf
        ├── variables.tf
        ├── terraform.tfvars
        └── outputs.tf
```

## 🚀 Quick Start

### 1. เข้าไปที่ environment

```bash
cd environments/dev
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Preview changes

```bash
terraform plan
```

### 4. Apply changes

```bash
terraform apply
```

## 📦 Modules

| Module | Description | Documentation |
|--------|-------------|---------------|
| `vpc` | สร้าง VPC, Subnets, IGW, NAT Gateway | [README](./modules/vpc/README.md) |
| `ec2` | สร้าง EC2 Instance, Security Group, IAM Role | [README](./modules/ec2/README.md) |

## 🔧 การใช้งาน Module

### VPC Module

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
}
```

## 📋 Requirements

- Terraform >= 1.0
- AWS CLI configured
- AWS credentials with appropriate permissions

## 🏷️ Environments

| Environment | Path | Description |
|-------------|------|-------------|
| dev | `environments/dev/` | Development environment |
| staging | `environments/staging/` | (เพิ่มทีหลัง) |
| prod | `environments/prod/` | (เพิ่มทีหลัง) |

## 📝 License

MIT
