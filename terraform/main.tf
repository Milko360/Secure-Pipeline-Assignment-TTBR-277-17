resource "aws_security_group" "web" {
  name        = "web-sg"
  description = "Web security group"

  ingress {
    description = "HTTPS from internal network only"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
