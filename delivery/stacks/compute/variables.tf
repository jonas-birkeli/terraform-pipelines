variable "ENVIRONMENT" {
  description = "Environment name (dev/test/prod)"
  type        = string
  default     = "dev"
}

variable "EXTERNAL_NETWORK_NAME" {
  type        = string
  description = "External network for floating IPs"
  default     = "ntnu-internal"
}

variable "VM_FLAVOR" {
  type        = string
  description = "Flavor name for VM"
  default     = "gx3.2c2r"
}

variable "IMAGE_ID" {
  type        = string
  description = "Image ID for VM"
  default     = "cf5dc427-0a2d-41ea-a9e8-d3e62e8477d0" # Ubuntu Noble numbat
}

variable "KEYPAIR_NAME" {
  type        = string
  description = "SSH keypair name"
}

variable "SG_NAME" {
  type        = string
  description = "Name of security group"
}

variable "SG_DESCRIPTION" {
  type    = string
  default = "Description of security group"
}

variable "SG_REMOTE_IP_PREFIX" {
  type        = string
  description = "Remove IP prefix, 10.0.0.0/8 for NTNU"
  default     = "10.0.0.0/8"
}