module "vpc" {
  source = "../modules/Vpc"
  cidr_block = var.cidr_block
}