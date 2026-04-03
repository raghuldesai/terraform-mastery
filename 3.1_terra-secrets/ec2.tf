resource "aws_instance" "web-1" {
  ami                         = "ami-0ec10929233384c7f"
  availability_zone           = "us-east-1a"
  instance_type               = "t2.medium"
  key_name                    = "testkey"
  subnet_id                   = aws_subnet.subnet1-public.id
  vpc_security_group_ids      = ["${aws_security_group.allow_all.id}"]
  associate_public_ip_address = true
  tags = {
    Name       = "Server-1"
    Owner      = "raghul"
    CostCenter = "ABCD"
  }
  user_data = <<-EOF
      #!/bin/bash
      	sudo apt-get update -y
      	sudo apt-get install -y mysql-client
      EOF
}