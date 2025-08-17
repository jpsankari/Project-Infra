provider "aws" {
  region = var.region
}

module "vpc" {
  source = "./modules/iac-vpc"
  region         = var.region
  vpc_cidr       = var.vpc_cidr
  public_subnets      = var.public_subnets
  private_subnets_app = merge(var.app_subnets, var.app_subnets)
  private_subnets_db  = merge(var.db_subnets, var.db_subnets)
  nat_subnets         = var.nat_subnets
  azs                 = var.azs
}
/*
module "nat_gateway" {
  source        = "./modules/nat_gateway"
  public_subnets = { for k, v in module.vpc.public_subnet_ids : var.azs[k] => v }
  vpc_id        = module.vpc.vpc_id
}
*/