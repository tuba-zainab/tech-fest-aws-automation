data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_key_pair" "techfest" {
  key_name   = "techfest-key"
  public_key = file("~/.ssh/techfest_key.pub")
}

resource "aws_instance" "web" {
  count = var.server_count

  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  subnet_id                   = element([aws_subnet.public_1.id, aws_subnet.public_2.id], count.index)
  vpc_security_group_ids      = [aws_security_group.web_sg.id]
  key_name                    = aws_key_pair.techfest.key_name
  associate_public_ip_address = true

  tags = {
    Name = "techfest-web-server-${count.index + 1}"
  }
}
