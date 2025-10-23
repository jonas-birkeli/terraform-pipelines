module "network" {
  source                = "../../modules/network"
  subnet_cidr           = "192.168.150.0/24"
  external_network_name = var.EXTERNAL_NETWORK_NAME
  environment           = var.ENVIRONMENT
}

module "vm" {
  source                = "../../modules/vm"
  network_id            = module.network.network_id
  subnet_id             = module.network.subnet_id
  external_network_name = var.EXTERNAL_NETWORK_NAME
  vm_flavor             = var.VM_FLAVOR
  image_id              = var.IMAGE_ID
  keypair_name          = var.KEYPAIR_NAME
  environment           = var.ENVIRONMENT

  depends_on = [module.network]
}
