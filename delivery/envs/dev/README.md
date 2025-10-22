## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_openstack"></a> [openstack](#requirement\_openstack) | ~> 3 |

## Providers

No providers.

## Modules

No modules.

## Resources

No resources.

## Inputs

No inputs.

## Outputs

No outputs.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_openstack"></a> [openstack](#requirement\_openstack) | ~> 3.3 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_network"></a> [network](#module\_network) | ../../modules/network | n/a |
| <a name="module_vm"></a> [vm](#module\_vm) | ../../modules/vm | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_app_cred_id"></a> [app\_cred\_id](#input\_app\_cred\_id) | Application credentials ID for provider | `string` | `""` | no |
| <a name="input_app_cred_secret"></a> [app\_cred\_secret](#input\_app\_cred\_secret) | Application credentials secret for provider | `string` | `""` | no |
| <a name="input_auth_url"></a> [auth\_url](#input\_auth\_url) | Auth URL for provider | `string` | `""` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment name (dev/test/prod) | `string` | `"dev"` | no |
| <a name="input_external_network_name"></a> [external\_network\_name](#input\_external\_network\_name) | External network for floating IPs | `string` | `"ntnu-internal"` | no |
| <a name="input_image_id"></a> [image\_id](#input\_image\_id) | Image ID for VM | `string` | `"cf5dc427-0a2d-41ea-a9e8-d3e62e8477d0"` | no |
| <a name="input_keypair_name"></a> [keypair\_name](#input\_keypair\_name) | SSH keypair name | `string` | `"id_rsa_ntnu"` | no |
| <a name="input_vm_flavor"></a> [vm\_flavor](#input\_vm\_flavor) | Flavor name for VM | `string` | `"gx3.2c2r"` | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->