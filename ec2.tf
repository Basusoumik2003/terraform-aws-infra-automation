resource "aws_instance" "app" {
ami = var.ami_id
instance_type = var.instance_type


# place EC2 in first private subnet
subnet_id = element(module.vpc.private_subnets, 0)


vpc_security_group_ids = [aws_security_group.ec2_sg.id]


iam_instance_profile = aws_iam_instance_profile.ec2_profile.name


user_data = file("user-data.sh")


associate_public_ip_address = false


tags = { Name = "${var.project_name}-ec2" }
}