resource "aws_instance" "public_ec2" {
    ami = var.ec2_ami
    instance_type = var.ec2_type
    key_name = var.key_name
    vpc_security_group_ids =[var.security_group]
    subnet_id = var.public_subnet

    user_data = file("E:/Terraform/Day-6-modules/module/ec2/user_data.sh")

    tags = {
        Name = "Public_ec2"
    }
  
}

resource "aws_instance" "private_ec2" {
    ami = var.ec2_ami
    instance_type = var.ec2_type
    key_name = var.key_name
    vpc_security_group_ids =[var.security_group]
    subnet_id = var.private_subnet

    

    tags = {
        Name = "Private_ec2"
    }
  
}


