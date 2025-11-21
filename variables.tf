variable "aws_region" {
description = "AWS region"
type = string
default = "ap-south-1"
}


variable "project_name" {
description = "Project name prefix"
type = string
default = "terraform-project"
}


variable "vpc_cidr" {
description = "VPC CIDR"
type = string
default = "10.0.0.0/16"
}


variable "public_subnet_cidrs" {
description = "List of public subnet CIDRs"
type = list(string)
default = ["10.0.1.0/24", "10.0.2.0/24"]
}


variable "private_subnet_cidrs" {
description = "List of private subnet CIDRs"
type = list(string)
default = ["10.0.3.0/24", "10.0.4.0/24"]
}


variable "instance_type" {
type = string
default = "t2.micro"
}


variable "ami_id" {
description = "AMI ID to use for EC2 (Ubuntu in Mumbai region is default)"
type = string
default = "ami-0e306788ff2473ccb"
}