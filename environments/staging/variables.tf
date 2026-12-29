variable "subscription_id" {
  description = "Azure Subscription ID. Can also be supplied via the ARM_SUBSCRIPTION_ID environment variable."
  type        = string
  default     = null
}

variable "environment" {
  description = "Environment name (e.g., dev, staging)."
  type        = string
}

variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "centralindia"
}

variable "resource_group_name" {
  description = "Name of the Resource Group for this environment."
  type        = string
}

variable "spn_display_name" {
  description = "Display name of the Service Principal for this environment."
  type        = string
}

variable "spn_role_name" {
  description = "RBAC role assigned to the Service Principal at subscription scope."
  type        = string
  default     = "Contributor"
}

variable "spn_password_rotation_days" {
  description = "Days before the Service Principal secret rotates/expires."
  type        = number
  default     = 365
}

variable "key_vault_name" {
  description = "Globally unique Azure Key Vault name (3-24 chars, alphanumeric and hyphens)."
  type        = string
}

variable "key_vault_purge_protection_enabled" {
  description = "Enable purge protection on the Key Vault."
  type        = bool
  default     = false
}

variable "aks_cluster_name" {
  description = "Name of the AKS cluster."
  type        = string
}

variable "aks_dns_prefix" {
  description = "DNS prefix for the AKS cluster."
  type        = string
}

variable "kubernetes_version" {
  description = "Optional Kubernetes version for the AKS cluster."
  type        = string
  default     = null
}

variable "default_node_pool_name" {
  description = "Name of the default system node pool."
  type        = string
  default     = "system"
}

variable "default_node_pool_vm_size" {
  description = "VM size for the default system node pool."
  type        = string
  default     = "Standard_D2s_v3"
}

variable "default_node_pool_node_count" {
  description = "Initial (or fixed) node count for the default system node pool."
  type        = number
  default     = 1
}

variable "default_node_pool_auto_scaling_enabled" {
  description = "Enable autoscaling for the default system node pool."
  type        = bool
  default     = false
}

variable "default_node_pool_min_count" {
  description = "Minimum node count for default system node pool autoscaling."
  type        = number
  default     = 1
}

variable "default_node_pool_max_count" {
  description = "Maximum node count for default system node pool autoscaling."
  type        = number
  default     = 3
}

variable "user_node_pool_name" {
  description = "Name of the additional user node pool."
  type        = string
  default     = "userpool"
}

variable "user_node_pool_vm_size" {
  description = "VM size for the additional user node pool."
  type        = string
  default     = "Standard_D2s_v3"
}

variable "user_node_pool_node_count" {
  description = "Initial (or fixed) node count for the additional user node pool."
  type        = number
  default     = 1
}

variable "user_node_pool_auto_scaling_enabled" {
  description = "Enable autoscaling for the additional user node pool."
  type        = bool
  default     = false
}

variable "user_node_pool_min_count" {
  description = "Minimum node count for user node pool autoscaling."
  type        = number
  default     = 1
}

variable "user_node_pool_max_count" {
  description = "Maximum node count for user node pool autoscaling."
  type        = number
  default     = 3
}

variable "tags" {
  description = "Common tags applied to resources in this environment."
  type        = map(string)
  default     = {}
}
