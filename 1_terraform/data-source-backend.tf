
data "aws_vpc" "terraform-aws-testing" {
  id = "vpc-04d66e3703e1cc822"
}

data "aws_subnet" "Terraform_Public_Subnet1-testing" {
  id = "subnet-0fa7085f6452466a4"
}

data "aws_security_group" "allow_all" {
  id = "sg-02e5b4ea2e3770a8d"
}


