resource "openstack_networking_secgroup_v2" "sg" {
  name        = var.sg_name
  description = var.sg_description
}


resource "openstack_networking_secgroup_rule_v2" "sg_rules" {
  direction         = var.direction
  ethertype         = var.ethertype
  protocol          = var.protocol
  port_range_min    = var.port_range_min
  port_range_max    = var.port_range_max
  remote_ip_prefix  = var.remote_ip_prefix
  security_group_id = openstack_networking_secgroup_v2.sg.id
}

terraform {
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 3.3"
    }
  }
  required_version = ">= 1.5.0"
}
