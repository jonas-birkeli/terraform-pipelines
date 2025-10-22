variable "environment" {
  type        = string
  description = "Environment name (dev/test/prod)"
}

variable "external_network_name" {
  type        = string
  description = "External network for floating IPs"
}

variable "vm_flavor" {
  type        = string
  description = "Flavor name for VM"
}

variable "image_id" {
  type        = string
  description = "Image ID for VM"
}

variable "keypair_name" {
  type        = string
  description = "SSH keypair name"
}
