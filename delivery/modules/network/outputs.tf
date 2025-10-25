
output "network_id" {
  description = "ID of network created"
  value       = openstack_networking_network_v2.network.id
}

output "subnet_id" {
  description = "ID of subnet created"
  value       = openstack_networking_subnet_v2.subnet.id
}