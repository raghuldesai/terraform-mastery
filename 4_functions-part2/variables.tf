variable "aws_region" {}
variable "vpc_cidr" {}
variable "vpc_name" {}
variable "key_name" {}
variable "azs" {}
variable "public-cidr-block" {}
variable "private-cidr-block" {}
variable "environment" {}
variable "ingress_ports" {
  type        = list(number)
  description = "List of allowed ingress ports"
}
variable "amis" {}
variable "key-name" {}