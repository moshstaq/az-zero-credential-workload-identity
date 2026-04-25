variable "resource_group_name" {
  description = "Resource group to deploy the NVA VM into"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "subnet_id" {
  description = "ID of snet-nva — output from hub_nva_subnet module"
  type        = string
}

variable "private_ip_address" {
  description = "Static private IP for the NVA NIC — must be within snet-nva CIDR"
  type        = string
}

variable "vm_name" {
  description = "Name of the NVA VM"
  type        = string
  default     = "vm-nva-hub"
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

variable "boot_diagnostics_storage_uri" {
  description = "Storage account blob URI for boot diagnostics"
  type        = string
}
