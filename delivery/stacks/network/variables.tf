variable "ENVIRONMENT" {
  description = "Environment name (dev/test/prod)"
  type        = string
  default     = "dev"
}

/*
variable "EXTERNAL_NETWORK_NAME" {
  type        = string
  description = "External network for floating IPs"
  default     = "ntnu-internal"
}
*/

variable "SUBNET_CIDR" {
  type        = string
  description = "Subnet CIDR"
}
