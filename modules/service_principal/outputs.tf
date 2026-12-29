output "application_id" {
  description = "Resource ID of the Azure AD Application."
  value       = azuread_application.this.id
}

output "client_id" {
  description = "Client (Application) ID of the Service Principal."
  value       = azuread_application.this.client_id
}

output "object_id" {
  description = "Object ID of the Service Principal."
  value       = azuread_service_principal.this.object_id
}

output "tenant_id" {
  description = "Tenant ID of the Service Principal."
  value       = data.azuread_client_config.current.tenant_id
}

output "subscription_id" {
  description = "Subscription ID where the role assignment was created."
  value       = data.azurerm_subscription.current.subscription_id
}

output "client_secret" {
  description = "Client secret value for the Service Principal."
  value       = azuread_service_principal_password.this.value
  sensitive   = true
}

output "client_secret_end_date" {
  description = "Expiration timestamp (RFC3339) of the Service Principal secret."
  value       = azuread_service_principal_password.this.end_date
}

output "role_assignment_id" {
  description = "ID of the subscription-level role assignment."
  value       = azurerm_role_assignment.subscription_role.id
}
