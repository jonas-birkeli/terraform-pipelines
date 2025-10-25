variable "environment" {
  description = "Type of environment working in (dev/staging/main)"
  type        = string
}

variable "subnet_cidr" {
  description = "Subnet CIDR for the network created"
  type        = string
}
variable "external_network_name" {
  description = "Name of network to attach to"
  type        = string
  default     = "ntnu-internal"
}