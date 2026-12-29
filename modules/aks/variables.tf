variable "cluster_name" {
  description = "Name of the AKS cluster."
  type        = string
}

variable "location" {
  description = "Azure region where the AKS cluster will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group for the AKS cluster."
  type        = string
}

variable "dns_prefix" {
  description = "DNS prefix specified when creating the managed cluster."
  type        = string
}

variable "kubernetes_version" {
  description = "Optional Kubernetes version for the AKS cluster. Null uses the region default."
  type        = string
  default     = null
}

variable "spn_client_id" {
  description = "Client ID of the Service Principal used by the AKS cluster."
  type        = string
}

variable "spn_client_secret" {
  description = "Client secret of the Service Principal used by the AKS cluster."
  type        = string
  sensitive   = true
}

# Default (system) node pool settings
variable "default_node_pool_name" {
  description = "Name of the default system node pool (1-12 lowercase alphanumeric chars)."
  type        = string
  default     = "system"
}

variable "default_node_pool_vm_size" {
  description = "VM size for nodes in the default system node pool."
  type        = string
  default     = "Standard_D2s_v3"
}

variable "default_node_pool_os_disk_size_gb" {
  description = "OS disk size in GB for the default system node pool."
  type        = number
  default     = 30
}

variable "default_node_pool_node_count" {
  description = "Initial (or fixed) node count for the default system node pool."
  type        = number
  default     = 1
}

variable "default_node_pool_auto_scaling_enabled" {
  description = "Enable autoscaling on the default system node pool."
  type        = bool
  default     = false
}

variable "default_node_pool_min_count" {
  description = "Minimum node count when default node pool autoscaling is enabled."
  type        = number
  default     = 1
}

variable "default_node_pool_max_count" {
  description = "Maximum node count when default node pool autoscaling is enabled."
  type        = number
  default     = 3
}

# Additional (user) node pool settings
variable "user_node_pool_name" {
  description = "Name of the additional user node pool (1-12 lowercase alphanumeric chars)."
  type        = string
  default     = "userpool"
}

variable "user_node_pool_vm_size" {
  description = "VM size for nodes in the user node pool."
  type        = string
  default     = "Standard_D2s_v3"
}

variable "user_node_pool_os_disk_size_gb" {
  description = "OS disk size in GB for the user node pool."
  type        = number
  default     = 30
}

variable "user_node_pool_node_count" {
  description = "Initial (or fixed) node count for the user node pool."
  type        = number
  default     = 1
}

variable "user_node_pool_auto_scaling_enabled" {
  description = "Enable autoscaling on the user node pool."
  type        = bool
  default     = false
}

variable "user_node_pool_min_count" {
  description = "Minimum node count when user node pool autoscaling is enabled."
  type        = number
  default     = 1
}

variable "user_node_pool_max_count" {
  description = "Maximum node count when user node pool autoscaling is enabled."
  type        = number
  default     = 3
}

variable "enable_node_public_ip" {
  description = "Assign public IP addresses directly to nodes in the AKS node pools."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags to apply to the AKS cluster and node pool."
  type        = map(string)
  default     = {}
}
