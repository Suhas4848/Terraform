output "public_ip" {
    value = aws_instance.Public_ec2.public_ip

  
}

output "private_ip" {
  value =  aws_instance.Private_ec2.private_ip
}