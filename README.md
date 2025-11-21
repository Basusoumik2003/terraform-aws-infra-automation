# 🚀 Terraform AWS Infrastructure Automation  
**Production-Ready AWS Setup using Terraform (IaC)**

This repository provisions a **production-style AWS environment** using Terraform.  
Perfect for DevOps, Cloud Engineering, SRE, and Infrastructure-as-Code demonstrations.

---

## 🌟 What this project deploys

- ✅ Custom VPC  
- ✅ Public & Private Subnets (2 each)  
- ✅ Internet Gateway & NAT Gateway  
- ✅ Application Load Balancer (ALB) with Listener & Target Group  
- ✅ EC2 instance (bootstrapped via user-data)  
- ✅ IAM Role & Instance Profile for EC2  
- ✅ Security Groups (SSH & HTTP rules)  
- ✅ S3 bucket with versioning  
- ✅ Modular Terraform code (root + vpc module)  
- ✅ Outputs for easy integration

---

## 🏗️ Architecture Overview

![alt text](image.png)

## 🗂 Project structure

terraform-aws-project/
├─ providers.tf
├─ variables.tf
├─ main.tf
├─ outputs.tf
├─ security-groups.tf
├─ ec2.tf
├─ alb.tf
├─ s3.tf
├─ iam.tf
├─ user-data.sh
└─ vpc/
├─ main.tf
├─ variables.tf
└─ outputs.tf



---

## ⚙️ Prerequisites

- Terraform >= 1.5.0  
- An AWS account with credentials configured (`aws configure` or environment vars)  
- IAM user with permissions to create VPC, EC2, ALB, S3, IAM, etc.

---

## 🚀 Deployment (copy & run)

```bash
# initialize Terraform
terraform init

# validate configuration
terraform validate

# preview changes
terraform plan

# apply (creates resources)
terraform apply -auto-approve


