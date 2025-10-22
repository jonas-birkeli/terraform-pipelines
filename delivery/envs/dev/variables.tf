variable "ENVIRONMENT" {
  type        = string
  description = "Environment name (dev/test/prod)"
}

variable "EXTERNAL_NETWORK_NAME" {
  type        = string
  description = "External network for floating IPs"
}

variable "VM_FLAVOR" {
  type        = string
  description = "Flavor name for VM"
}

variable "IMAGE_ID" {
  type        = string
  description = "Image ID for VM"
}

variable "KEYPAIR_NAME" {
  type        = string
  description = "SSH keypair name"
}
