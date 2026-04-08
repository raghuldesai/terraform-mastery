module "dev_ec2_1" {
  source      = "../modules/compute"
  environment = module.dev_vpc_1.environment
  amis = {
    us-east-1 = "ami-0866a3c8686eaeeba"
    us-east-2 = "ami-0ea3c35c5c3284d82"
  }
  aws_region      = var.aws_region
  key_name        = "testkey"
  public_subnets  = module.dev_vpc_1.public-subnet
  private_subnets = module.dev_vpc_1.private-subnet
  sg_id           = module.dev_sg_1.sg_id
  vpc_name        = module.dev_vpc_1.vpc_name
}