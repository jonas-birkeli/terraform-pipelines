module "network" {
  source                = "../../modules/network"
  network_name          = "dev-network"
  subnet_name           = "dev-subnet"
  subnet_cidr           = "192.168.150.0/24"
  router_name           = "dev-router"
  external_network_name = var.external_network_name
  environment           = var.environment

  providers = {
    openstack = openstack
  }
}

module "vm" {
  source                = "../../modules/vm"
  network_id            = module.network.network_id
  subnet_id             = module.network.subnet_id
  external_network_name = var.external_network_name
  vm_flavor             = var.vm_flavor
  image_id              = var.image_id
  keypair_name          = var.keypair_name
  environment           = var.environment

  depends_on = [module.network]

  providers = {
    openstack = openstack
  }
}
