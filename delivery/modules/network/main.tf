# Network
resource "openstack_networking_network_v2" "network" {
  name           = "${var.environment}-network"
  admin_state_up = true
}

# Subnet
resource "openstack_networking_subnet_v2" "subnet" {
  name        = "${var.environment}-subnet"
  network_id  = openstack_networking_network_v2.network.id
  cidr        = var.subnet_cidr
  ip_version  = 4
  enable_dhcp = true
}

# External network lookup
data "openstack_networking_network_v2" "external" {
  name = "^${var.external_network_name}$"
}

# Router
resource "openstack_networking_router_v2" "router" {
  name                = "${var.environment}-router"
  admin_state_up      = true
  external_network_id = data.openstack_networking_network_v2.external.id
}


# Attach subnet to router
resource "openstack_networking_router_interface_v2" "router_iface" {
  router_id = openstack_networking_router_v2.router.id
  subnet_id = openstack_networking_subnet_v2.subnet.id
}





terraform {
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 3.3"
    }
  }
}


terraform {
  required_version = ">= 1.5.0"
}
