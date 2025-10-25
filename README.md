# Oblig 2 - IAC

This project uses a CI/CD pipeline for testing and creating an infrastructure with different modules.


## Workflow
The workflow is split into three branches.
#
To push into dev, you must satisfy all steps in the pre-commit file.
- terraform fmt
- terraform validate
- terraform tflint
- terraform docs
- checkov 
#
Code pushed from dev will trigger `terraform apply` for all stacks, and create a pull-request from dev to staging.

Merging this pull-request results in the same workflow being ran for the staging branch, where everything is applied.

# TODO merge with main
# Requirements for workflow

### Github secrets
For authentication, each of these must be set as github repository secrets for the runner to do its thing.

- `APPLICATION_CREDENTIALS_ID`    - for Openstack authentication  
- `APPLICATION_CREDENTIALS_SECRET` - for Openstack authentication  
- `OS_AUTH_URL` - or Openstack authentication  
- `GH_ACCESS_TOKEN` - For Pull requests (Github Access Token)
- `GITLAB_ACCESS_TOKEN` - For state managment (Gitlab Access Token)
- `GITLAB_USERNAME` - For state managment

### Github Environment variables
For actual usage, each of these must be set for the terraform infrastructure to work properly and be accessable to you.
- `TF_VAR_ENVIRONMENT` - Per branch (dev, staging, main)
- `TF_VAR_EXTERNAL_NETWORK_NAME` - Should be ntnu-internal
- `TF_VAR_IMAGE_ID` - Compute image id
- `TF_VAR_KEYPAIR_NAME` - For SSH support to compute instances
- `TF_VAR_SUBNET_CIDR` - duh
- `TF_VAR_VM_FLAVOR` - Compute flavor

### Runner setup
The runner is bundled into the project. If you already have a runner, skip this. Start with fill out the credentials in the `.env.example` file, then run the following

```bash
# Make env accessible to sourcer
$ ~ cp .env.example .env 

# Source new credentials
$ ~ source set-env.sh

# Create infra
$ ~ cd bootstrap/
$ ~ terraform apply
```
Terraform should output the ip to ssh into. There, paste the runner code, run `run.sh` in background and exit. Cloud-init fixes all prequisits on startup.
<!-- BEGIN_TF_DOCS -->
## Requirements

No requirements.

## Providers

No providers.

## Modules

No modules.

## Resources

No resources.

## Inputs

No inputs.

## Outputs

No outputs.
<!-- END_TF_DOCS -->