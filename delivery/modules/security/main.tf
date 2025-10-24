resource "openstack_networking_secgroup_v2" "sg" {
  name        = var.SG_NAME
  description = var.SG_DESCRIPTION
}


resource "openstack_networking_secgroup_rule_v2" "sg_rules" {
  direction         = var.DIRECTION
  ethertype         = var.ETHERTYPE
  protocol          = var.PROTOCOL
  port_range_min    = var.PORT_RANGE_MIN
  port_range_max    = var.PORT_RANGE_MAX
  remote_ip_prefix  = var.REMOTE_IP_PREFIX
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
