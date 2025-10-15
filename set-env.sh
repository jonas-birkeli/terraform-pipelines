#!/usr/bin/env bash

# Load variables
source .env

# Export OpenStack env
export OS_AUTH_URL
export OS_USERNAME
export OS_PASSWORD
export OS_PROJECT_ID
export OS_USER_DOMAIN_NAME
export OS_DOMAIN_NAME

# Export Terraform HTTP backend credentials
export TF_HTTP_USERNAME=$GITLAB_USERNAME
export TF_HTTP_PASSWORD=$GITLAB_ACCESS_TOKEN

echo "Environment ready."