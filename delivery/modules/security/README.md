<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_openstack"></a> [openstack](#requirement\_openstack) | ~> 3.3 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_openstack"></a> [openstack](#provider\_openstack) | 3.3.2 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [openstack_networking_secgroup_rule_v2.sg_rules](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_secgroup_rule_v2) | resource |
| [openstack_networking_secgroup_v2.sg](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_secgroup_v2) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_direction"></a> [direction](#input\_direction) | Direction of security group (INGRESS/egress) | `string` | `"ingress"` | no |
| <a name="input_ethertype"></a> [ethertype](#input\_ethertype) | IP version (IPv4/IPv6) | `string` | `"IPv4"` | no |
| <a name="input_port_range_max"></a> [port\_range\_max](#input\_port\_range\_max) | Stop value of port range | `number` | n/a | yes |
| <a name="input_port_range_min"></a> [port\_range\_min](#input\_port\_range\_min) | Start value of port range | `number` | n/a | yes |
| <a name="input_protocol"></a> [protocol](#input\_protocol) | Protocol for security group (tcp default) | `string` | `"tcp"` | no |
| <a name="input_remote_ip_prefix"></a> [remote\_ip\_prefix](#input\_remote\_ip\_prefix) | Ip of remote access (10.0.0.0/8 default) | `string` | `"10.0.0.0/8"` | no |
| <a name="input_sg_description"></a> [sg\_description](#input\_sg\_description) | n/a | `string` | `"Description of security group"` | no |
| <a name="input_sg_name"></a> [sg\_name](#input\_sg\_name) | Name of security group | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_sg_id"></a> [sg\_id](#output\_sg\_id) | Security group ID |
<!-- END_TF_DOCS -->