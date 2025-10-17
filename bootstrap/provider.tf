terraform {
  required_version = ">= 0.14.0"
  backend "http" {
    address        = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30966/terraform/state/runner"
    lock_address   = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30966/terraform/state/runner/lock"
    unlock_address = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30966/terraform/state/runner/lock"
    username       = "jonasbi"
    lock_method    = "POST"
    unlock_method  = "DELETE"
    retry_wait_min = 5
  }

  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 3"
    }
  }
}

provider "openstack" {}