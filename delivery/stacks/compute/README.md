<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_openstack"></a> [openstack](#requirement\_openstack) | ~> 3.3 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_terraform"></a> [terraform](#provider\_terraform) | n/a |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_ssh-sg"></a> [ssh-sg](#module\_ssh-sg) | ../../modules/security | n/a |
| <a name="module_vm"></a> [vm](#module\_vm) | ../../modules/vm | n/a |

## Resources

| Name | Type |
|------|------|
| [terraform_remote_state.network](https://registry.terraform.io/providers/hashicorp/terraform/latest/docs/data-sources/remote_state) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_ENVIRONMENT"></a> [ENVIRONMENT](#input\_ENVIRONMENT) | Environment name (dev/test/prod) | `string` | `"dev"` | no |
| <a name="input_EXTERNAL_NETWORK_NAME"></a> [EXTERNAL\_NETWORK\_NAME](#input\_EXTERNAL\_NETWORK\_NAME) | External network for floating IPs | `string` | `"ntnu-internal"` | no |
| <a name="input_IMAGE_ID"></a> [IMAGE\_ID](#input\_IMAGE\_ID) | Image ID for VM | `string` | `"cf5dc427-0a2d-41ea-a9e8-d3e62e8477d0"` | no |
| <a name="input_KEYPAIR_NAME"></a> [KEYPAIR\_NAME](#input\_KEYPAIR\_NAME) | SSH keypair name | `string` | n/a | yes |
| <a name="input_SG_DESCRIPTION"></a> [SG\_DESCRIPTION](#input\_SG\_DESCRIPTION) | n/a | `string` | `"Description of security group"` | no |
| <a name="input_SG_NAME"></a> [SG\_NAME](#input\_SG\_NAME) | Name of security group | `string` | n/a | yes |
| <a name="input_SG_REMOTE_IP_PREFIX"></a> [SG\_REMOTE\_IP\_PREFIX](#input\_SG\_REMOTE\_IP\_PREFIX) | Remove IP prefix, 10.0.0.0/8 for NTNU | `string` | `"10.0.0.0/8"` | no |
| <a name="input_VM_FLAVOR"></a> [VM\_FLAVOR](#input\_VM\_FLAVOR) | Flavor name for VM | `string` | `"gx3.2c2r"` | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
