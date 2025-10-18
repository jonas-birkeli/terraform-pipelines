## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_openstack"></a> [openstack](#requirement\_openstack) | ~> 3 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_openstack"></a> [openstack](#provider\_openstack) | 3.3.2 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [openstack_compute_instance_v2.bootstrap_vm](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/compute_instance_v2) | resource |
| [openstack_networking_floatingip_associate_v2.fip_assoc](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_floatingip_associate_v2) | resource |
| [openstack_networking_floatingip_v2.bootstrap_fip](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_floatingip_v2) | resource |
| [openstack_networking_network_v2.bootstrap_network](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_network_v2) | resource |
| [openstack_networking_port_v2.vm_port](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_port_v2) | resource |
| [openstack_networking_router_interface_v2.router_iface](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_router_interface_v2) | resource |
| [openstack_networking_router_v2.bootstrap_router](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_router_v2) | resource |
| [openstack_networking_secgroup_rule_v2.ssh_rule](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_secgroup_rule_v2) | resource |
| [openstack_networking_secgroup_v2.ssh_sg](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_secgroup_v2) | resource |
| [openstack_networking_subnet_v2.bootstrap_subnet](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_subnet_v2) | resource |
| [openstack_networking_network_v2.external](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/data-sources/networking_network_v2) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_external_network_name"></a> [external\_network\_name](#input\_external\_network\_name) | n/a | `string` | `"ntnu-internal"` | no |
| <a name="input_network_name"></a> [network\_name](#input\_network\_name) | n/a | `string` | `"bootstrap-net"` | no |
| <a name="input_os_auth_url"></a> [os\_auth\_url](#input\_os\_auth\_url) | OpenStack Auth URL | `string` | n/a | yes |
| <a name="input_os_domain_name"></a> [os\_domain\_name](#input\_os\_domain\_name) | OpenStack Domain Name | `string` | n/a | yes |
| <a name="input_os_password"></a> [os\_password](#input\_os\_password) | OpenStack Password | `string` | n/a | yes |
| <a name="input_os_project_id"></a> [os\_project\_id](#input\_os\_project\_id) | OpenStack Project ID | `string` | n/a | yes |
| <a name="input_os_user_domain_name"></a> [os\_user\_domain\_name](#input\_os\_user\_domain\_name) | OpenStack User Domain Name | `string` | n/a | yes |
| <a name="input_os_username"></a> [os\_username](#input\_os\_username) | OpenStack Username | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | OpenStack region | `string` | `"RegionOne"` | no |
| <a name="input_router_name"></a> [router\_name](#input\_router\_name) | n/a | `string` | `"bootstrap-router"` | no |
| <a name="input_ssh_key_name"></a> [ssh\_key\_name](#input\_ssh\_key\_name) | Existing SSH key name in OpenStack | `string` | `"id_rsa_ntnu"` | no |
| <a name="input_subnet_cidr"></a> [subnet\_cidr](#input\_subnet\_cidr) | n/a | `string` | `"192.168.100.0/24"` | no |
| <a name="input_subnet_name"></a> [subnet\_name](#input\_subnet\_name) | n/a | `string` | `"bootstrap-subnet"` | no |
| <a name="input_vm_flavor"></a> [vm\_flavor](#input\_vm\_flavor) | n/a | `string` | `"gx3.2c2r"` | no |
| <a name="input_vm_image"></a> [vm\_image](#input\_vm\_image) | n/a | `string` | `"cf5dc427-0a2d-41ea-a9e8-d3e62e8477d0"` | no |
| <a name="input_vm_name"></a> [vm\_name](#input\_vm\_name) | n/a | `string` | `"bootstrap-vm"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_bootstrap_network_id"></a> [bootstrap\_network\_id](#output\_bootstrap\_network\_id) | Network ID of bootstrap network |
| <a name="output_bootstrap_router_id"></a> [bootstrap\_router\_id](#output\_bootstrap\_router\_id) | n/a |
| <a name="output_bootstrap_subnet_id"></a> [bootstrap\_subnet\_id](#output\_bootstrap\_subnet\_id) | n/a |
| <a name="output_bootstrap_vm_floating_ip"></a> [bootstrap\_vm\_floating\_ip](#output\_bootstrap\_vm\_floating\_ip) | Floating IP assigned to the bootstrap VM |
| <a name="output_bootstrap_vm_id"></a> [bootstrap\_vm\_id](#output\_bootstrap\_vm\_id) | ID of the bootstrap VM |
| <a name="output_bootstrap_vm_name"></a> [bootstrap\_vm\_name](#output\_bootstrap\_vm\_name) | n/a |

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_openstack"></a> [openstack](#requirement\_openstack) | ~> 3 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_openstack"></a> [openstack](#provider\_openstack) | 3.3.2 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [openstack_compute_instance_v2.bootstrap_vm](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/compute_instance_v2) | resource |
| [openstack_networking_floatingip_associate_v2.fip_assoc](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_floatingip_associate_v2) | resource |
| [openstack_networking_floatingip_v2.bootstrap_fip](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_floatingip_v2) | resource |
| [openstack_networking_network_v2.bootstrap_network](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_network_v2) | resource |
| [openstack_networking_port_v2.vm_port](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_port_v2) | resource |
| [openstack_networking_router_interface_v2.router_iface](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_router_interface_v2) | resource |
| [openstack_networking_router_v2.bootstrap_router](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_router_v2) | resource |
| [openstack_networking_secgroup_rule_v2.ssh_rule](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_secgroup_rule_v2) | resource |
| [openstack_networking_secgroup_v2.ssh_sg](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_secgroup_v2) | resource |
| [openstack_networking_subnet_v2.bootstrap_subnet](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/resources/networking_subnet_v2) | resource |
| [openstack_networking_network_v2.external](https://registry.terraform.io/providers/terraform-provider-openstack/openstack/latest/docs/data-sources/networking_network_v2) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_external_network_name"></a> [external\_network\_name](#input\_external\_network\_name) | n/a | `string` | `"ntnu-internal"` | no |
| <a name="input_network_name"></a> [network\_name](#input\_network\_name) | n/a | `string` | `"bootstrap-net"` | no |
| <a name="input_os_auth_url"></a> [os\_auth\_url](#input\_os\_auth\_url) | OpenStack Auth URL | `string` | n/a | yes |
| <a name="input_os_domain_name"></a> [os\_domain\_name](#input\_os\_domain\_name) | OpenStack Domain Name | `string` | n/a | yes |
| <a name="input_os_password"></a> [os\_password](#input\_os\_password) | OpenStack Password | `string` | n/a | yes |
| <a name="input_os_project_id"></a> [os\_project\_id](#input\_os\_project\_id) | OpenStack Project ID | `string` | n/a | yes |
| <a name="input_os_user_domain_name"></a> [os\_user\_domain\_name](#input\_os\_user\_domain\_name) | OpenStack User Domain Name | `string` | n/a | yes |
| <a name="input_os_username"></a> [os\_username](#input\_os\_username) | OpenStack Username | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | OpenStack region | `string` | `"RegionOne"` | no |
| <a name="input_router_name"></a> [router\_name](#input\_router\_name) | n/a | `string` | `"bootstrap-router"` | no |
| <a name="input_ssh_key_name"></a> [ssh\_key\_name](#input\_ssh\_key\_name) | Existing SSH key name in OpenStack | `string` | `"id_rsa_ntnu"` | no |
| <a name="input_subnet_cidr"></a> [subnet\_cidr](#input\_subnet\_cidr) | n/a | `string` | `"192.168.100.0/24"` | no |
| <a name="input_subnet_name"></a> [subnet\_name](#input\_subnet\_name) | n/a | `string` | `"bootstrap-subnet"` | no |
| <a name="input_vm_flavor"></a> [vm\_flavor](#input\_vm\_flavor) | n/a | `string` | `"gx3.2c2r"` | no |
| <a name="input_vm_image"></a> [vm\_image](#input\_vm\_image) | n/a | `string` | `"cf5dc427-0a2d-41ea-a9e8-d3e62e8477d0"` | no |
| <a name="input_vm_name"></a> [vm\_name](#input\_vm\_name) | n/a | `string` | `"bootstrap-vm"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_bootstrap_network_id"></a> [bootstrap\_network\_id](#output\_bootstrap\_network\_id) | Network ID of bootstrap network |
| <a name="output_bootstrap_router_id"></a> [bootstrap\_router\_id](#output\_bootstrap\_router\_id) | n/a |
| <a name="output_bootstrap_subnet_id"></a> [bootstrap\_subnet\_id](#output\_bootstrap\_subnet\_id) | n/a |
| <a name="output_bootstrap_vm_floating_ip"></a> [bootstrap\_vm\_floating\_ip](#output\_bootstrap\_vm\_floating\_ip) | Floating IP assigned to the bootstrap VM |
| <a name="output_bootstrap_vm_id"></a> [bootstrap\_vm\_id](#output\_bootstrap\_vm\_id) | ID of the bootstrap VM |
| <a name="output_bootstrap_vm_name"></a> [bootstrap\_vm\_name](#output\_bootstrap\_vm\_name) | n/a |
<!-- END_TF_DOCS -->