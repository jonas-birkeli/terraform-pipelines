module "ssh-sg" {
  source           = "../../modules/security"
  sg_name          = var.SG_NAME
  sg_description   = var.SG_DESCRIPTION
  remote_ip_prefix = var.SG_REMOTE_IP_PREFIX
  port_range_min   = 22
  port_range_max   = 22
}

module "vm" {
  source                = "../../modules/vm" # compute-v1.0.0
  network_id            = data.terraform_remote_state.network.outputs.network_id
  subnet_id             = data.terraform_remote_state.network.outputs.subnet_id
  external_network_name = var.EXTERNAL_NETWORK_NAME
  vm_flavor             = var.VM_FLAVOR
  image_id              = var.IMAGE_ID
  keypair_name          = var.KEYPAIR_NAME
  environment           = var.ENVIRONMENT
  security_group_ids    = [module.ssh-sg.sg_id]
}
