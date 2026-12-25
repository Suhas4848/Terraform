module "vpc" {
  source = "./module/vpc"


  vpc_cidr           = var.vpc_cidr
  Public_subnet-cidr = var.Public_subnet-cidr

  public_az = var.public_az

  Private_subnet-cidr = var.Private_subnet-cidr
  private_az          = var.private_az

  sg_name         = var.sg_name
  sg_ingress_port = var.sg_ingress_port

}


module "ec2" {

  source   = "./module/ec2"
  ec2_ami  = var.ec2_ami
  ec2_type = var.ec2_type
  key_name = var.key_name

  security_group = module.vpc.sg_id
  public_subnet  = module.vpc.public_subnet_id
  private_subnet = module.vpc.private_subnet_id


}