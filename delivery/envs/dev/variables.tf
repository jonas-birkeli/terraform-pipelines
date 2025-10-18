variable "environment" {
  type        = string
  description = "Environment name (dev/test/prod)"
  default     = "dev"
}

variable "external_network_name" {
  type        = string
  description = "External network for floating IPs"
  default     = "ntnu-internal"
}

variable "vm_flavor" {
  type        = string
  description = "Flavor name for VM"
  default     = "gx3.2c2r"
}

variable "image_id" {
  type        = string
  description = "Image ID for VM"
  default     = "cf5dc427-0a2d-41ea-a9e8-d3e62e8477d0"
}

variable "keypair_name" {
  type        = string
  description = "SSH keypair name"
  default     = "id_rsa_ntnu"
}
