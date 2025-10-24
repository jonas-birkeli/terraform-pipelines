output "sg_id" {
  description = "Security group ID"
  value       = openstack_networking_secgroup_v2.sg.id
}
