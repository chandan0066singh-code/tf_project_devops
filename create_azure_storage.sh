#!/usr/bin/env bash
set -euo pipefail

# Configuration (override any value via environment variables)
RESOURCE_GROUP="${RESOURCE_GROUP:-demo-devops435-rg}"
LOCATION="${LOCATION:-centralindia}"

# Storage account names must be globally unique, 3-24 chars, lowercase letters and numbers only
DEV_STORAGE_ACCOUNT="${DEV_STORAGE_ACCOUNT:-demodevops435devsa}"
STAGE_STORAGE_ACCOUNT="${STAGE_STORAGE_ACCOUNT:-demodevops435stagesa}"

# Blob container names (lowercase letters, numbers, and hyphens only)
DEV_CONTAINER="${DEV_CONTAINER:-dev-blobs}"
STAGE_CONTAINER="${STAGE_CONTAINER:-stage-blobs}"

SKU="${SKU:-Standard_LRS}"

# Ensure Azure CLI is installed
if ! command -v az >/dev/null 2>&1; then
  echo "Error: Azure CLI (az) is not installed or not in PATH." >&2
  exit 1
fi

# Ensure user is logged in
if ! az account show >/dev/null 2>&1; then
  echo "Error: Not logged in to Azure. Run 'az login' and try again." >&2
  exit 1
fi

create_storage_and_container() {
  local env_name="$1"
  local sa_name="$2"
  local container_name="$3"

  echo "Creating ${env_name} storage account '${sa_name}'..."
  az storage account create \
    --name "$sa_name" \
    --resource-group "$RESOURCE_GROUP" \
    --location "$LOCATION" \
    --sku "$SKU" \
    --kind StorageV2 \
    --allow-blob-public-access false \
    --min-tls-version TLS1_2 \
    --tags environment="$env_name" \
    --output none

  echo "Retrieving access key for '${sa_name}'..."
  local account_key
  account_key="$(az storage account keys list \
    --resource-group "$RESOURCE_GROUP" \
    --account-name "$sa_name" \
    --query "[0].value" \
    --output tsv)"

  echo "Creating blob container '${container_name}' in '${sa_name}'..."
  az storage container create \
    --name "$container_name" \
    --account-name "$sa_name" \
    --account-key "$account_key" \
    --output none
}

echo "Creating resource group '${RESOURCE_GROUP}' in '${LOCATION}'..."
az group create \
  --name "$RESOURCE_GROUP" \
  --location "$LOCATION" \
  --output none

create_storage_and_container "dev" "$DEV_STORAGE_ACCOUNT" "$DEV_CONTAINER"
create_storage_and_container "stage" "$STAGE_STORAGE_ACCOUNT" "$STAGE_CONTAINER"

echo ""
echo "Done. Resources created:"
echo "  Resource Group : ${RESOURCE_GROUP} (${LOCATION})"
echo "  Dev Storage    : ${DEV_STORAGE_ACCOUNT} -> container '${DEV_CONTAINER}'"
echo "  Stage Storage  : ${STAGE_STORAGE_ACCOUNT} -> container '${STAGE_CONTAINER}'"
