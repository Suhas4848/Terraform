resource "aws_instancce" "ec2"{
    ami = "ami-03db9d0d2480429f1"
    instance_type = "t3.micro"
    key_name = "ubantu"
    vpc_security_group_ids =[ ]

    tags = {
        name = "my_server"
    }

}