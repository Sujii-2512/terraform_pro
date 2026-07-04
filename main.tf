provider "aws" {
  region     = "ap-south-1"
  access_key = ""
  secret_key = ""
}

resource "aws_instance" "example" {
  ami           = "ami-01a00762f46d584a1"
  instance_type = "t3.micro"
  key_name      = "sridevi_jsp"
  count         = "1"
  tags = {
    Name = "check"
  }
  security_groups = [aws_security_group.example_sg.name]
  user_data       = file("sample.sh")
}

resource "aws_security_group" "example_sg" {
  tags = {
    Name = "securityexample"
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

output "public_ip" {
  value = aws_instance.example[0].public_ip
}

output "private_ip" {
  value = aws_instance.example[0].private_ip
}

output "public_dns" {
  value = aws_instance.example[0].public_dns
}