module "network" {
  source                = "../../modules/network"
  subnet_cidr           = var.SUBNET_CIDR
  external_network_name = var.EXTERNAL_NETWORK_NAME
  environment           = var.ENVIRONMENT
}
