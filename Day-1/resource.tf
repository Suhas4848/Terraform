resource "aws_instance" "ec2"{
    ami = "ami-03db9d0d2480429f1"
    instance_type = "t3.micro"
    key_name = "ubantu"
    vpc_security_group_ids =["sg-0342c970be8133595"]

    tags = {
        Name = "my_first_instance"
    }

}