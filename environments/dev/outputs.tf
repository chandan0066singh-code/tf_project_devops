output "resource_group_name" {
  description = "Name of the environment Resource Group."
  value       = module.resource_group.name
}

output "resource_group_location" {
  description = "Region of the environment Resource Group."
  value       = module.resource_group.location
}

output "spn_client_id" {
  description = "Client ID of the environment Service Principal."
  value       = module.service_principal.client_id
}

output "spn_role_assignment_id" {
  description = "ID of the subscription-level Contributor role assignment."
  value       = module.service_principal.role_assignment_id
}

output "key_vault_name" {
  description = "Name of the Azure Key Vault storing SPN credentials."
  value       = module.key_vault.name
}

output "key_vault_uri" {
  description = "URI of the Azure Key Vault."
  value       = module.key_vault.vault_uri
}

output "key_vault_secret_names" {
  description = "Names of the SPN secrets stored in Key Vault."
  value       = module.key_vault.secret_names
}

output "aks_cluster_name" {
  description = "Name of the AKS cluster."
  value       = module.aks.cluster_name
}

output "aks_cluster_fqdn" {
  description = "FQDN of the AKS cluster."
  value       = module.aks.cluster_fqdn
}

output "aks_user_node_pool_name" {
  description = "Name of the additional AKS user node pool."
  value       = module.aks.user_node_pool_name
}
