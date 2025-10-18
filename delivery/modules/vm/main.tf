# VM Port
resource "openstack_networking_port_v2" "vm_port" {
  network_id = var.network.id
  fixed_ip {
    subnet_id = var.subnet.id
  }
}

# VM
resource "openstack_compute_instance_v2" "vm" {
  name            = "${var.environment}-vm"
  flavor_name     = var.vm_flavor
  image_id          = var.image_id
  key_pair        = var.keypair_name

  network {
    port = openstack_networking_port_v2.vm_port.id
  }

  security_groups = ["default"]
}

# Floating IP
resource "openstack_networking_floatingip_v2" "fip" {
  pool = var.external_network_name
}

# Associate the floating IP to the VM
resource "openstack_compute_floatingip_associate_v2" "fip_assoc" {
  floating_ip = openstack_networking_floatingip_v2.fip.address

  port_id       = openstack_networking_port_v2.vm_port.id
}