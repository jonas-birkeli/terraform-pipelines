output "vm_ip" {
  description = "Floating IP associated with VM"
  value       = openstack_networking_floatingip_v2.fip.address
}
