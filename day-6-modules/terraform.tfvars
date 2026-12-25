vpc_cidr           = "10.0.0.0/16"

Public_subnet-cidr = "10.0.0.0/20"

public_az = "ap-south-1a"

Private_subnet-cidr = "10.0.16.0/20"
private_az          = "ap-south-1b"

sg_name         = "my_sg"
sg_ingress_port = 80


ec2_ami  = "ami-03db9d0d2480429f1"
ec2_type = "t3.micro"
key_name = "ubantu"