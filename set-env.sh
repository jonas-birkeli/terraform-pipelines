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

export TF_VAR_os_auth_url=$OS_AUTH_URL
export TF_VAR_os_username=$OS_USERNAME
export TF_VAR_os_password=$OS_PASSWORD
export TF_VAR_os_project_id=$OS_PROJECT_ID
export TF_VAR_os_user_domain_name=$OS_USER_DOMAIN_NAME
export TF_VAR_os_domain_name=$OS_DOMAIN_NAME
export TF_VAR_region=$REGION

# Export Terraform HTTP backend credentials
export TF_HTTP_USERNAME="$GITLAB_USERNAME"
export TF_HTTP_PASSWORD="$GITLAB_ACCESS_TOKEN"

echo "Environment ready."