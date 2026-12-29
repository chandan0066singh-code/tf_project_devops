output "cluster_id" {
  description = "ID of the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.id
}

output "cluster_name" {
  description = "Name of the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.name
}

output "cluster_fqdn" {
  description = "FQDN of the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.fqdn
}

output "user_node_pool_id" {
  description = "ID of the additional user node pool."
  value       = azurerm_kubernetes_cluster_node_pool.user.id
}

output "user_node_pool_name" {
  description = "Name of the additional user node pool."
  value       = azurerm_kubernetes_cluster_node_pool.user.name
}

output "kube_config_raw" {
  description = "Raw kubeconfig for accessing the AKS cluster."
  value       = azurerm_kubernetes_cluster.this.kube_config_raw
  sensitive   = true
}
