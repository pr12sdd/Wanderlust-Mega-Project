resource aws_key_pair "mykeypair"{
    key_name = "aws-public-key"
    public_key = file("id_ed25519.pub")
}

resource aws_default_vpc "myvpc"{
    tags={
        Name="aws_default_vpc"
    }
}

resource "aws_security_group" "mysecuritygroup" {
     name = "aws-security-group"
     description = "This is my server security group"
                                    
     ingress{
        from_port=22
        to_port=22
        protocol="tcp"
        cidr_blocks=["0.0.0.0/0"]
        description="Port 22 open for this security group"
    }

    ingress{
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks=["0.0.0.0/0"]
        description="Port 80 open for security group"    
    }

    ingress{
        from_port=443
        to_port = 443
        protocol = "tcp"
        cidr_blocks=["0.0.0.0/0"]
        description="Port 443 open for security group"    
    }

    ingress {
        from_port=8080
        to_port=8080
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "Port 8080 open for security group"
    }

    ingress {
        from_port=9000
        to_port = 9000
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "Port 9000 open for this security group"
    }

    egress{
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        description = "Outbound rules for the security group"
    }

    tags={
        Name="aws-security-group"
    }
}

resource "aws_instance" "myserver"{
    key_name=aws_key_pair.mykeypair.key_name
    security_groups = [aws_security_group.mysecuritygroup.name]
    ami=var.ami
    instance_type = "t2.large"

    root_block_device {
      volume_size = var.volume-size
      volume_type = var.volume_type
    }

    tags={
        Name="my_aws_instance"
    }


}