variable "os_auth_url" {
  type        = string
  description = "OpenStack Auth URL"
}

variable "os_username" {
  type        = string
  description = "OpenStack Username"
}

variable "os_password" {
  type        = string
  description = "OpenStack Password"
  sensitive   = true
}

variable "os_project_id" {
  type        = string
  description = "OpenStack Project ID"
}

variable "os_user_domain_name" {
  type        = string
  description = "OpenStack User Domain Name"
}

variable "os_domain_name" {
  type        = string
  description = "OpenStack Domain Name"
}

variable "region" {
  type        = string
  description = "OpenStack region"
  default     = "RegionOne"
}

variable "network_name" {
  type        = string
  default     = "bootstrap-net"
}

variable "subnet_name" {
  type        = string
  default     = "bootstrap-subnet"
}

variable "subnet_cidr" {
  type        = string
  default     = "192.168.100.0/24"
}

variable "router_name" {
  type        = string
  default     = "bootstrap-router"
}

variable "external_network_name" {
  type        = string
  default     = "ntnu-internal"
}

variable "vm_name" {
  type        = string
  default     = "bootstrap-vm"
}

variable "vm_image" {
  type        = string
  default     = "cf5dc427-0a2d-41ea-a9e8-d3e62e8477d0"
}

variable "vm_flavor" {
  type        = string
  default     = "gx3.2c2r"
}

variable "ssh_key_name" {
  type        = string
  description = "Existing SSH key name in OpenStack"
  default     = "id_rsa_ntnu"
}