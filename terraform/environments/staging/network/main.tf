module "network" {
  source = "../../../modules/network"

  project            = var.project
  env                = var.env
  vpc_cidr           = var.vpc_cidr
  azs                = var.azs
  single_nat_gateway = var.single_nat_gateway
}
