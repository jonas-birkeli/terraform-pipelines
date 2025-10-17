output "bootstrap_vm_id" {
  value       = openstack_compute_instance_v2.bootstrap_vm.id
  description = "ID of the bootstrap VM"
}

output "bootstrap_vm_name" {
  value       = openstack_compute_instance_v2.bootstrap_vm.name
}

output "bootstrap_vm_floating_ip" {
  value       = openstack_networking_floatingip_v2.bootstrap_fip.address
  description = "Floating IP assigned to the bootstrap VM"
}

output "bootstrap_network_id" {
  value       = openstack_networking_network_v2.bootstrap_network.id
  description = "Network ID of bootstrap network"
}

output "bootstrap_subnet_id" {
  value       = openstack_networking_subnet_v2.bootstrap_subnet.id
}

output "bootstrap_router_id" {
  value       = openstack_networking_router_v2.bootstrap_router.id
}
