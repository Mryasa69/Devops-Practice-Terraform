variable "amiID" {
  type = map(string)
}

resource "aws_instance" "web" {
  ami                    = var.amiID[data.aws_region.current.name]
  instance_type          = "t3.micro"
  key_name               = "dove-key"
  vpc_security_group_ids = [aws_security_group.dove-sg.id]
  tags = {
    Name = "Dove-web"
    Name = "Dove"
  }
}

resource "aws_ec2_instance_state" "web-state" {
  instance_id = aws_instance.web.id
  state       = "running"
}

data "aws_region" "current" {}