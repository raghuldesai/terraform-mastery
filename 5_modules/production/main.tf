#This Terraform Code Deploys Basic VPC Infra.
provider "aws" {
  region = var.aws_region
}

terraform {
  backend "s3" {
    bucket = "terra-testing1412"
    key    = "prod-infra.tfstate"
    region = "us-east-1"
  }
}