output "id" {
  description = "ID of the Azure Key Vault."
  value       = azurerm_key_vault.this.id
}

output "name" {
  description = "Name of the Azure Key Vault."
  value       = azurerm_key_vault.this.name
}

output "vault_uri" {
  description = "URI of the Azure Key Vault."
  value       = azurerm_key_vault.this.vault_uri
}

output "secret_names" {
  description = "Names of the SPN secrets stored in Key Vault."
  value = [
    azurerm_key_vault_secret.spn_client_id.name,
    azurerm_key_vault_secret.spn_client_secret.name,
    azurerm_key_vault_secret.spn_tenant_id.name,
    azurerm_key_vault_secret.spn_subscription_id.name,
  ]
}
