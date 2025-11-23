resource "aws_key_pair" "mykeypair" {
    key_name="agentkeypair"
    public_key = file("id_ed25519.pub")
}

resource "aws_default_vpc" "myvpc" {
    tags={
        Name="agentdefaultvpc"
    }
}

resource "aws_security_group" "mysg" {
  name="agentsecuritygroup"
  description = "This  is the security group for the agent node"
  
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Security group port 22 open"
  }

  egress{
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Outbound all ports open"
  }
  tags={
    Name="agentsecuritygroup"
  }
}

resource "aws_instance" "myinstance" {
  key_name = aws_key_pair.mykeypair.key_name
  security_groups = [aws_security_group.mysg.name]
  instance_type = var.aws-instance-type
  ami=var.aws-ami

  root_block_device{
    volume_size = var.aws-volume-size
    volume_type = var.aws-volume-type
  }

  tags={
        Name="myec2instance"
  }
}