
output "network_id" {
  description = "ID of network created"
  value       = openstack_networking_network_v2.network.id
}

output "subnet_id" {
  description = "ID of subnet created"
  value       = openstack_networking_subnet_v2.subnet.id
}

output "external_network_name_used" {
  description = "The external network name that Terraform is using"
  value       = var.external_network_name
}
