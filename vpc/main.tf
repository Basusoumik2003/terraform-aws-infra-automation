resource "aws_vpc" "main" {
cidr_block = var.vpc_cidr
enable_dns_hostnames = true
enable_dns_support = true


tags = {
Name = "${var.project_name}-vpc"
}
}


resource "aws_internet_gateway" "igw" {
vpc_id = aws_vpc.main.id
tags = { Name = "${var.project_name}-igw" }
}


# Public subnets
resource "aws_subnet" "public" {
count = length(var.public_subnet_cidrs)
vpc_id = aws_vpc.main.id
cidr_block = var.public_subnet_cidrs[count.index]
map_public_ip_on_launch = true
tags = { Name = "${var.project_name}-public-${count.index}" }
}


# Private subnets
resource "aws_subnet" "private" {
count = length(var.private_subnet_cidrs)
vpc_id = aws_vpc.main.id
cidr_block = var.private_subnet_cidrs[count.index]
tags = { Name = "${var.project_name}-private-${count.index}" }
}


# Public route table and association
resource "aws_route_table" "public_rt" {
vpc_id = aws_vpc.main.id
tags = { Name = "${var.project_name}-public-rt" }
}


resource "aws_route" "public_route" {
route_table_id = aws_route_table.public_rt.id
destination_cidr_block = "0.0.0.0/0"
gateway_id = aws_internet_gateway.igw.id
}


resource "aws_route_table_association" "public_assoc" {
count = length(aws_subnet.public)
route_table_id = aws_route_table.public_rt.id
subnet_id = aws_subnet.public[count.index].id
}