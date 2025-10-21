#!/usr/bin/env bash

# Load variables
source .env

# Export OpenStack env


export OS_AUTH_URL
export OS_IDENTITY_API_VERSION
export OS_INTERFACE
export OS_ENDPOINT_TYPE

export OS_USERDOMAIN_NAME
export OS_DOMAIN_NAME
export OS_USERNAME
export OS_PASSWORD
export OS_PROJECT_ID
export OS_USERNAME
export OS_PASSWORD
export OS_PROJECT_ID
export APPLICATION_ID
export APPLICATION_SECRET
export TF_VAR_os_project_id=$OS_PROJECT_ID

# Export Terraform HTTP backend credentials
export TF_HTTP_USERNAME="$GITLAB_USERNAME"
export TF_HTTP_PASSWORD="$GITLAB_ACCESS_TOKEN"

# Export Terraform Provider credentials (OpenStack)
export OS_AUTH_URL="$OS_AUTH_URL"
export OS_APPLICATION_CREDENTIAL_ID="$APPLICATION_ID"
export OS_APPLICATION_CREDENTIAL_SECRET="$APPLICATION_SECRET"


echo "Environment ready."