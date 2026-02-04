data "aws_ami" "amazon_linx" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

resource "aws_instance" "app_server" {
  ami           = data.aws_ami.amazon_linx.id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.private.id

  vpc_security_group_ids = [aws_security_group.private_instance_sg.id]

  root_block_device {
    encrypted = true
  }

  tags = {
    Name = "${var.environment}-app-server"
  }
}
