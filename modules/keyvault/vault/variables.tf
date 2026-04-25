variable "kv_name" {
  description = "Globally unique Key Vault name — 3 to 24 characters, alphanumeric and hyphens only"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group to deploy Key Vault into — rg-data-access"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tenant_id" {
  description = "Entra ID tenant ID — required by Key Vault for token validation"
  type        = string
}

variable "subnet_id" {
  description = "Resource ID of snet-data-access — where the private endpoint is placed"
  type        = string
}

variable "private_dns_zone_id" {
  description = "Resource ID of the privatelink.vaultcore.azure.net zone — for A record registration"
  type        = string
}

variable "managed_identity_principal_id" {
  description = "Principal ID of the managed identity — receives Key Vault Secrets User role"
  type        = string
}

variable "log_analytics_workspace_id" {
  description = "Resource ID of law-platform — destination for Key Vault audit logs"
  type        = string
}
