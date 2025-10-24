variable "SG_NAME" {
  type        = string
  description = "Name of security group"
}

variable "SG_DESCRIPTION" {
  type    = string
  default = "Description of security group"
}

variable "DIRECTION" {
  type        = string
  description = "Direction of security group (INGRESS/egress)"
  default     = "ingress"
}

variable "ETHERTYPE" {
  type        = string
  description = "IP version (IPv4/IPv6)"
  default     = "IPv4"
}

variable "PROTOCOL" {
  type        = string
  description = "Protocol for security group (tcp default)"
  default     = "tcp"
}

variable "PORT_RANGE_MIN" {
  type        = number
  description = "Start value of port range"
}

variable "PORT_RANGE_MAX" {
  type        = number
  description = "Stop value of port range"
}

variable "REMOTE_IP_PREFIX" {
  type        = string
  description = "Ip of remote access (10.0.0.0/8 default)"
  default     = "10.0.0.0/8" # NTNU network
}