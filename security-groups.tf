resource "aws_security_group" "ec2_sg" {
name = "${var.project_name}-ec2-sg"
description = "Allow HTTP and SSH"
vpc_id = module.vpc.vpc_id


ingress {
from_port = 22
to_port = 22
protocol = "tcp"
cidr_blocks = ["0.0.0.0/0"]
}


ingress {
from_port = 80
to_port = 80
protocol = "tcp"
cidr_blocks = ["0.0.0.0/0"]
}


egress {
from_port = 0
to_port = 0
protocol = "-1"
cidr_blocks = ["0.0.0.0/0"]
}


tags = { Name = "${var.project_name}-ec2-sg" }
}