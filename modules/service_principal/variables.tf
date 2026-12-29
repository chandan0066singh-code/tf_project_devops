variable "display_name" {
  description = "Display name for the Azure AD Application and Service Principal."
  type        = string
}

variable "role_definition_name" {
  description = "Azure RBAC role assigned to the Service Principal at the subscription scope."
  type        = string
  default     = "Contributor"
}

variable "password_rotation_days" {
  description = "Number of days before the Service Principal secret rotates/expires."
  type        = number
  default     = 365
}
