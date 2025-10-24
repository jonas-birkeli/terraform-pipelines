variable "sg_name" {
  type        = string
  description = "Name of security group"
}

variable "sg_description" {
  type    = string
  default = "Description of security group"
}

variable "direction" {
  type        = string
  description = "Direction of security group (INGRESS/egress)"
  default     = "ingress"
}

variable "ethertype" {
  type        = string
  description = "IP version (IPv4/IPv6)"
  default     = "IPv4"
}

variable "protocol" {
  type        = string
  description = "Protocol for security group (tcp default)"
  default     = "tcp"
}

variable "port_range_min" {
  type        = number
  description = "Start value of port range"
}

variable "port_range_max" {
  type        = number
  description = "Stop value of port range"
}

variable "remote_ip_prefix" {
  type        = string
  description = "Ip of remote access (10.0.0.0/8 default)"
  default     = "10.0.0.0/8" # NTNU network
}