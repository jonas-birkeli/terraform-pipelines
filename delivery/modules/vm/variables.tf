variable "environment" {
  description = "Environment for module"
  type        = string
}

variable "keypair_name" {
  description = "Name of keypair for autentication"
  type        = string
}

variable "external_network_name" {
  description = "Name of external IP pool name"
  type        = string
  default     = "ntnu-internal"
}

variable "network_id" {
  description = "Id of network to attach to"
  type        = string
}

variable "subnet_id" {
  description = "Id of subnet to attach to"
  type        = string
}

variable "image_id" {
  description = "Id of image to use"
  type        = string
}

variable "vm_flavor" {
  description = "Flavor of image to use"
  type        = string
}

variable "security_group_ids" {
  description = "List of security group IDs to attach to the VM port"
  type        = list(string)
}