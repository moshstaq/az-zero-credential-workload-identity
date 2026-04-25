variable "resource_group_name" {
  description = "Resource group to deploy the workload VM into — rg-app-dev"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "subnet_id" {
  description = "Resource ID of snet-app in vnet-app-dev"
  type        = string
}

variable "vm_name" {
  description = "Name of the workload VM"
  type        = string
  default     = "vm-workload-appdev"
}

variable "vm_size" {
  description = "VM SKU — B1s is free tier eligible"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Local admin username"
  type        = string
}

variable "admin_ssh_public_key" {
  description = "SSH public key for authentication"
  type        = string
}

variable "managed_identity_resource_id" {
  description = "Full resource ID of the User-Assigned Managed Identity to attach"
  type        = string
}

variable "managed_identity_client_id" {
  description = "Client ID of the managed identity — written to cloud-init for az login"
  type        = string
}

variable "boot_diagnostics_storage_uri" {
  description = "Storage account blob URI for boot diagnostics"
  type        = string
}

variable "key_vault_uri" {
  description = "URI of the Key Vault — written to cloud-init for validation script"
  type        = string
}
