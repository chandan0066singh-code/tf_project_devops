resource "azurerm_kubernetes_cluster" "this" {
  name                = var.cluster_name
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = var.dns_prefix
  kubernetes_version  = var.kubernetes_version
  tags                = var.tags

  default_node_pool {
    name                   = var.default_node_pool_name
    vm_size                = var.default_node_pool_vm_size
    os_disk_size_gb        = var.default_node_pool_os_disk_size_gb
    auto_scaling_enabled   = var.default_node_pool_auto_scaling_enabled
    node_count             = var.default_node_pool_node_count
    min_count              = var.default_node_pool_auto_scaling_enabled ? var.default_node_pool_min_count : null
    max_count              = var.default_node_pool_auto_scaling_enabled ? var.default_node_pool_max_count : null
    node_public_ip_enabled = var.enable_node_public_ip
  }

  service_principal {
    client_id     = var.spn_client_id
    client_secret = var.spn_client_secret
  }

  network_profile {
    network_plugin    = "azure"
    load_balancer_sku = "standard"
  }

  node_provisioning_profile {
    mode = "Manual"
  }

  lifecycle {
    ignore_changes = [
      default_node_pool[0].node_count,
    ]
  }
}

resource "azurerm_kubernetes_cluster_node_pool" "user" {
  name                   = var.user_node_pool_name
  kubernetes_cluster_id  = azurerm_kubernetes_cluster.this.id
  vm_size                = var.user_node_pool_vm_size
  os_disk_size_gb        = var.user_node_pool_os_disk_size_gb
  mode                   = "User"
  auto_scaling_enabled   = var.user_node_pool_auto_scaling_enabled
  node_count             = var.user_node_pool_node_count
  min_count              = var.user_node_pool_auto_scaling_enabled ? var.user_node_pool_min_count : null
  max_count              = var.user_node_pool_auto_scaling_enabled ? var.user_node_pool_max_count : null
  node_public_ip_enabled = var.enable_node_public_ip
  tags                   = var.tags

  lifecycle {
    ignore_changes = [
      node_count,
    ]
  }
}
