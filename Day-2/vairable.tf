variable "ami" {
    default = "ami-03db9d0d2480429f1"
  
}
variable "instance_type" {
    default = "t3.micro"
}
 
variable "key_name" {
    default = "ubantu"
}
variable "sg" {
    default = "sg-0342c970be8133595"
}
variable "volume_size" {
    default = 10
}

variable "volume_type" {
    default = "gp3"
}