data "aws_vpc" "default" {
    default = true
}
resource "aws_security_group" "sg" {
    name = "my-security-group"
    description = "My security group"
    vpc_id = data.aws_vpc.default.vpc.id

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
        cidr_blocks = ["0.0.0/0"]
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "my-security-group"
    }
}

resource "aws_instance" "ec2" {
    ami = "ami-03db9d0d2480429f1"
    instance_type = "t3.micro"
    key_name = "ubantu"
    vpc_security_group_ids = [aws_security_group.sg.id]
    user_data = file("/root/terraform/Day-3/user_data.sh")
    root_block_device {
        volume_size = 10
        volume_type = "gp3"
    }
     
    tags = {
        Name = "my_instance"
    } 

}