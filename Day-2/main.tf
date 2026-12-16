resource "aws_insrance" "ec2" {
    ami = var.ami
    instance_type = var.instance_type
    key_name = var.key_name
    vpc_security_group_ids = [var.sg]

    root_block_device {
        volume_size = var.volume_size
        volume_type = var.volume_type
    }
     
    tags = {
        Name = "my_instance"
    } 

}