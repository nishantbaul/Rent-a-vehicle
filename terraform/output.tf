output "Ec2_public_ip" {
  value = aws_instance.rent_server.public_ip
}

output "vpc_id"{
    value = aws_vpc.rent_vpc.id
}