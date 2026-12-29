variable "name" {
  description = "Globally unique name of the Azure Key Vault (3-24 chars, alphanumeric and hyphens)."
  type        = string
}

variable "location" {
  description = "Azure region where the Key Vault will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group for the Key Vault."
  type        = string
}

variable "sku_name" {
  description = "SKU name of the Key Vault ('standard' or 'premium')."
  type        = string
  default     = "standard"
}

variable "soft_delete_retention_days" {
  description = "Number of days to retain soft-deleted items."
  type        = number
  default     = 7
}

variable "purge_protection_enabled" {
  description = "Enable purge protection for the Key Vault."
  type        = bool
  default     = false
}

variable "spn_client_id" {
  description = "Client ID of the Service Principal to store as a secret."
  type        = string
}

variable "spn_client_secret" {
  description = "Client secret of the Service Principal to store as a secret."
  type        = string
  sensitive   = true
}

variable "spn_tenant_id" {
  description = "Tenant ID of the Service Principal to store as a secret."
  type        = string
}

variable "spn_subscription_id" {
  description = "Subscription ID to store as a secret."
  type        = string
}

variable "tags" {
  description = "Tags to apply to the Key Vault and its secrets."
  type        = map(string)
  default     = {}
}
