data "azuread_client_config" "current" {}

data "azurerm_subscription" "current" {}

resource "azuread_application" "this" {
  display_name = var.display_name
  owners       = [data.azuread_client_config.current.object_id]
}

resource "azuread_service_principal" "this" {
  client_id = azuread_application.this.client_id
  owners    = [data.azuread_client_config.current.object_id]
}

resource "time_rotating" "password" {
  rotation_days = var.password_rotation_days
}

resource "azuread_service_principal_password" "this" {
  service_principal_id = azuread_service_principal.this.id
  display_name         = "${var.display_name}-secret"
  end_date             = timeadd(time_rotating.password.rfc3339, "${var.password_rotation_days * 24}h")

  rotate_when_changed = {
    rotation = time_rotating.password.id
  }
}

resource "azurerm_role_assignment" "subscription_role" {
  scope                = data.azurerm_subscription.current.id
  role_definition_name = var.role_definition_name
  principal_id         = azuread_service_principal.this.object_id
}
