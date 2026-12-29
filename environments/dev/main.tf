locals {
  common_tags = merge(
    {
      environment = var.environment
      managed_by  = "terraform"
    },
    var.tags
  )
}

module "resource_group" {
  source = "../../modules/resource_group"

  name     = var.resource_group_name
  location = var.location
  tags     = local.common_tags
}

module "service_principal" {
  source = "../../modules/service_principal"

  display_name           = var.spn_display_name
  role_definition_name   = var.spn_role_name
  password_rotation_days = var.spn_password_rotation_days
}

module "key_vault" {
  source = "../../modules/key_vault"

  name                     = var.key_vault_name
  location                 = module.resource_group.location
  resource_group_name      = module.resource_group.name
  purge_protection_enabled = var.key_vault_purge_protection_enabled

  spn_client_id       = module.service_principal.client_id
  spn_client_secret   = module.service_principal.client_secret
  spn_tenant_id       = module.service_principal.tenant_id
  spn_subscription_id = module.service_principal.subscription_id

  tags = local.common_tags
}

module "aks" {
  source = "../../modules/aks"

  cluster_name        = var.aks_cluster_name
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  dns_prefix          = var.aks_dns_prefix
  kubernetes_version  = var.kubernetes_version

  spn_client_id     = module.service_principal.client_id
  spn_client_secret = module.service_principal.client_secret

  default_node_pool_name                 = var.default_node_pool_name
  default_node_pool_vm_size              = var.default_node_pool_vm_size
  default_node_pool_node_count           = var.default_node_pool_node_count
  default_node_pool_auto_scaling_enabled = var.default_node_pool_auto_scaling_enabled
  default_node_pool_min_count            = var.default_node_pool_min_count
  default_node_pool_max_count            = var.default_node_pool_max_count

  user_node_pool_name                 = var.user_node_pool_name
  user_node_pool_vm_size              = var.user_node_pool_vm_size
  user_node_pool_node_count           = var.user_node_pool_node_count
  user_node_pool_auto_scaling_enabled = var.user_node_pool_auto_scaling_enabled
  user_node_pool_min_count            = var.user_node_pool_min_count
  user_node_pool_max_count            = var.user_node_pool_max_count

  tags = local.common_tags

  # Ensure subscription-level Contributor role assignment finishes before AKS creation
  depends_on = [module.service_principal]
}
