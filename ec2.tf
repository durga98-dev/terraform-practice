resource "aws_instance" "terraform_ec2"{
    ami = ""
    instance_type = "t3.micro"
    vpc_security_group_ids = [  ]
    tags = {
        name = "terraform-demo"
    }
}

resource "aws_security_group" "terraform_sg"{
    name = "terraform-sg"
    description = "Allow outbound and inbound rules"
    egress {
        from_port = 0
        to_port = 0
        cidr_blocks = [ "0.0.0.0/0" ]
        protocol = "-1"
    }

    ingress {
        from_port = 22
        to_port = 22
        cidr_blocks = [ "0.0.0.0/0" ]
        protocol = "tcp"
    }

    tags = {
        name = terraform_sg
    }
}