# terraform-aws-project


🚀 Terraform AWS Infrastructure — Complete Production Setup

A fully automated AWS Cloud Infrastructure built using Terraform (Infrastructure as Code).
This project creates a production-style environment including:

✔ VPC
✔ Public + Private Subnets
✔ Internet Gateway & NAT Gateway
✔ EC2 Instance
✔ Application Load Balancer (ALB)
✔ IAM Roles & Instance Profiles
✔ Security Groups
✔ S3 Bucket
✔ User-data Automated Server Setup

Ideal for DevOps, Cloud Engineering, SRE, and IaC learning or professional demonstrations.


## 📌 Architecture Overview

                            ┌───────────────────────────────┐
                            │        Public Subnets          │
                            │   ┌───────────────────────┐    │
Internet → ALB → TargetGrp →│   │  Application LB       │    │
                            │   └───────────────────────┘    │
                            │                               │
                            └──────────────┬────────────────┘
                                           │
                             ┌─────────────┴──────────────┐
                             │       Private Subnets       │
                             │   ┌──────────────────────┐  │
                             │   │     EC2 Instance     │  │
                             │   └──────────────────────┘  │
                             └─────────────┬──────────────┘
                                           │
                             ┌─────────────┴──────────────┐
                             │  NAT Gateway (Outbound)     │
                             └─────────────────────────────┘


## 🛠 Features

1. Production-grade VPC with CIDR blocks
2. 2 public + 2 private subnets across AZs
3. Internet Gateway + NAT Gateway
4. ALB with listeners and target groups
5. EC2 Bootstrapped using user-data.sh
6. Secure IAM role and instance profile
7. S3 bucket for storage/logs
8. Modular, reusable folder structure
9. Outputs for easy integration


## Quick start


1. Install Terraform >= 1.5.0
2. Configure AWS credentials (AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY or via AWS CLI)
3. Run:


```bash
terraform init
terraform validate
terraform plan
terraform apply -auto-approve
terraform destroy
