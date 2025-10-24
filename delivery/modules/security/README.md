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
| <a name="input_DIRECTION"></a> [DIRECTION](#input\_DIRECTION) | Direction of security group (INGRESS/egress) | `string` | `"ingress"` | no |
| <a name="input_ETHERTYPE"></a> [ETHERTYPE](#input\_ETHERTYPE) | IP version (IPv4/IPv6) | `string` | `"IPv4"` | no |
| <a name="input_PORT_RANGE_MAX"></a> [PORT\_RANGE\_MAX](#input\_PORT\_RANGE\_MAX) | Stop value of port range | `number` | n/a | yes |
| <a name="input_PORT_RANGE_MIN"></a> [PORT\_RANGE\_MIN](#input\_PORT\_RANGE\_MIN) | Start value of port range | `number` | n/a | yes |
| <a name="input_PROTOCOL"></a> [PROTOCOL](#input\_PROTOCOL) | Protocol for security group (tcp default) | `string` | `"tcp"` | no |
| <a name="input_REMOTE_IP_PREFIX"></a> [REMOTE\_IP\_PREFIX](#input\_REMOTE\_IP\_PREFIX) | Ip of remote access (10.0.0.0/8 default) | `string` | `"10.0.0.0/8"` | no |
| <a name="input_SG_DESCRIPTION"></a> [SG\_DESCRIPTION](#input\_SG\_DESCRIPTION) | n/a | `string` | `"Description of security group"` | no |
| <a name="input_SG_NAME"></a> [SG\_NAME](#input\_SG\_NAME) | Name of security group | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_sg_id"></a> [sg\_id](#output\_sg\_id) | Security group ID |
<!-- END_TF_DOCS -->