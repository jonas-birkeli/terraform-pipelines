# Automatic infrasturcture with workflows

An automatic infrastructure project using workflows to create environments with terraform. Creates a network, a VM modoule with a default security group allowing SSH. 

## Workflow
The workflow is split into three branches.

#### IDE to dev
To push into dev, you must satisfy all steps in the pre-commit file.
- terraform fmt
- terraform validate
- terraform tflint
- terraform docs
- checkov 

These are only enforced on push, and not baked into any workflow.
#### Dev to staging
Code pushed from dev will trigger `terraform apply` for all stacks in the ` Deploy dev and staging` workflow, and create a pull-request from dev to staging automatically. 
Merging this pull-request results in the same workflow being ran for the staging branch, where everything is applied.

By splitting the dev and staging by a PR creates a space for the developer to test wether dev actually works before merging. 

#### Staging to main
For code to enter main, run the `Create PR to main` workflow to automaticlally create the pull request. 
Once merged, the `Deploy Main (Automatic)` will be ran, and the environment will be automatically created on openstack. 

Main should be protected, and this two-step verification reflects that. 
# Design choices
Instead of using folders, this project uses branches to split production code from development code. Each backend is accessed through the branch name + its stack name. I chose this because of less repeating code and the ease of managing multiple branches in github UI.

The downside is each branch must have its respecivte environment variables manually added to GitHub. Secrets can be set up once and forgotten about. 
# Requirements for workflow

### Github secrets
For authentication, each of these must be set as github repository secrets for the runner to do its thing.

- `APPLICATION_CREDENTIALS_ID`    - for Openstack authentication  
- `APPLICATION_CREDENTIALS_SECRET` - for Openstack authentication  
- `OS_AUTH_URL` - for Openstack authentication  
- `GH_ACCESS_TOKEN` - For Pull requests (Github Access Token)
- `GITLAB_ACCESS_TOKEN` - For state managment (Gitlab Access Token)
- `GITLAB_USERNAME` - For state managment

### Github Environment variables
For actual usage, each of these must be set for the terraform infrastructure to work properly and be accessable to you.
- `TF_VAR_EXTERNAL_NETWORK_NAME` - Optional (ntnu-internal default)
- `TF_VAR_IMAGE_ID` - Compute image id (Default Ubuntu 24.04)
- `TF_VAR_KEYPAIR_NAME` - For SSH support to compute instances
- `TF_VAR_SUBNET_CIDR` - duh
- `TF_VAR_VM_FLAVOR` - Compute flavor (default 40gb 2cpu)
- `TF_VAR_SG_NAME` - Custom SG name
- `TF_VAR_SG_DESCRIPTION` - Custom SG description
- `TF_VAR_SG_REMOTE_IP_PREFIX` - Ingress IP prefix to VM (Default 10.0.0.0/8)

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
Terraform should output the ip to ssh into. There, paste the runner code (found at GitHub -> Settings -> Actions -> Runners -> New  self-hosted runner), run 
```bash
sudo ./svc.sh install
sudo ./svc.sh start
``` 
and exit. Cloud-init fixes all prequisits on startup.

### Local setup
This project is not made to be ran locally. To do so, create backend.tfvars for HTTP backend in each stack and fill the variables found in README.md for the stack.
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