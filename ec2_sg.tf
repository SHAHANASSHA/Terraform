provider "aws" {
region = "ap-southeast-1"
}
resource "aws_security_group" "newsg" {
name = "newsg123"
description = "This is my terraform sg"
vpc_id = "vpc-0a34fda831134a199"

ingress{
from_port = 80
to_port = 80
description = "Allow http"
protocol = "tcp"
cidr_blocks = ["0.0.0.0/0"]
}
ingress{
from_port = 22
to_port = 22
description = "Allow ssh"
protocol = "tcp"
cidr_blocks = ["0.0.0.0/0"]
}
egress{
from_port = 0
to_port = 0
description = "Allow all"
protocol = "-1"
cidr_blocks = ["0.0.0.0/0"]
}
}
