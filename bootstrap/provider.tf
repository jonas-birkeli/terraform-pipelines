terraform {
  required_version = ">= 1.5.0"

  backend "http" {
    address        = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30966/terraform/state/runner"
    lock_address   = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30966/terraform/state/runner/lock"
    unlock_address = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30966/terraform/state/runner/lock"
    lock_method    = "POST"
    unlock_method  = "DELETE"
  }
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 3.3"
    }
  }
}

provider "openstack" {
  #auth_url                      = var.auth_url
  #application_credential_id     = var.app_cred_id
  #application_credential_secret = var.app_cred_secret
}
