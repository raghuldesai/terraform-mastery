provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "web-1" {
  ami                         = "ami-0c3389a4fa5bddaad"
  availability_zone           = "us-east-1a"
  instance_type               = "t2.micro"
  key_name                    = "testkey"
  subnet_id                   = data.aws_subnet.Terraform_Public_Subnet1-testing.id
  vpc_security_group_ids      = [data.aws_security_group.allow_all.id]
  associate_public_ip_address = true
  tags = {
    Name       = "Server-1"
    Env        = "Prod"
    Owner      = "sai"
    CostCenter = "ABCD"
  }
}