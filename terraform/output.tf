output "ec2-public-ip"{
    value = aws_instance.myserver.public_ip
}

output "ec2-private-ip"{
    value=aws_instance.myserver.private_ip
}