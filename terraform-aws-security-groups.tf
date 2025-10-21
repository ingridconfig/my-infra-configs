resource "aws_security_group" "allow_tls" {
  name        = "allow_tls"
  description = "Allow TLS inbound traffic"
  vpc_id      = "vpc-xxxxxxxxxxxxxxxxx" # Replace with your VPC ID

  ingress {
    description = "TLS from anywhere"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow_tls"
  }
}

resource "aws_security_group_rule" "allow_icmp" {
  type             = "ingress"
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4        = "0.0.0.0/0"
  from_port        = 8
  to_port          = 0
  protocol         = "icmp"
}


output "security_group_id" {
  value = aws_security_group.allow_tls.id
  description = "The ID of the security group"
}
