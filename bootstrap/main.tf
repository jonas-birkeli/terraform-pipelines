# Network
resource "openstack_networking_network_v2" "bootstrap_network" {
  name           = var.network_name
  admin_state_up = true
}

# Subnet
resource "openstack_networking_subnet_v2" "bootstrap_subnet" {
  name        = var.subnet_name
  network_id  = openstack_networking_network_v2.bootstrap_network.id
  cidr        = var.subnet_cidr
  ip_version  = 4
  enable_dhcp = true
}

# Router
resource "openstack_networking_router_v2" "bootstrap_router" {
  name                = var.router_name
  external_network_id = data.openstack_networking_network_v2.external.id
  admin_state_up      = true
}

# Attach subnet to router
resource "openstack_networking_router_interface_v2" "router_iface" {
  router_id = openstack_networking_router_v2.bootstrap_router.id
  subnet_id = openstack_networking_subnet_v2.bootstrap_subnet.id
}

# External network lookup
data "openstack_networking_network_v2" "external" {
  name = var.external_network_name
}

# Security group (allow SSH)
resource "openstack_networking_secgroup_v2" "ssh_sg" {
  name = "id_rsa_ntnu"
}

resource "openstack_networking_secgroup_rule_v2" "ssh_rule" {
  direction         = "ingress"
  remote_ip_prefix  = "0.0.0.0/0" # allow SSH from anywhere
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  security_group_id = openstack_networking_secgroup_v2.ssh_sg.id
  #remote_ip_prefix = var.subnet_cidr
}

# VM Port
resource "openstack_networking_port_v2" "vm_port" {
  network_id = openstack_networking_network_v2.bootstrap_network.id
  fixed_ip {
    subnet_id = openstack_networking_subnet_v2.bootstrap_subnet.id
  }
}

# Floating IP
resource "openstack_networking_floatingip_v2" "bootstrap_fip" {
  pool = var.external_network_name
}


# Server / VM
resource "openstack_compute_instance_v2" "bootstrap_vm" {
  name            = var.vm_name
  image_id        = var.vm_image
  flavor_name     = var.vm_flavor
  key_pair        = var.ssh_key_name
  security_groups = [openstack_networking_secgroup_v2.ssh_sg.name]
  network {
    port = openstack_networking_port_v2.vm_port.id
  }

  user_data = file("cloud_init.yaml")

}


# Associate the floating IP to the VM
resource "openstack_networking_floatingip_associate_v2" "fip_assoc" {
  floating_ip = openstack_networking_floatingip_v2.bootstrap_fip.address
  port_id     = openstack_networking_port_v2.vm_port.id
}