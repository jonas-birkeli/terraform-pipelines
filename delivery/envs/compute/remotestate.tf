data "terraform_remote_state" "network" {
  backend = "http"
  config = {
    address        = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30966/terraform/state/${var.ENVIRONMENT}-network"
    lock_address   = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30966/terraform/state/${var.ENVIRONMENT}-network/lock"
    unlock_address = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30966/terraform/state/${var.ENVIRONMENT}-network/lock"
    username       = "jonabi"
    lock_method    = "POST"
    unlock_method  = "DELETE"
    retry_wait_min = 5
  }
}
