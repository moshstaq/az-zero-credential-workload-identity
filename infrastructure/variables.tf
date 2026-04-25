variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "eastus2"
}

variable "naming_prefix" {
  description = "Short prefix applied to all resource names"
  type        = string
  default     = "platform"
}

variable "nva_subnet_cidr" {
  description = "CIDR for the new NVA subnet in vnet-hub"
  type        = string
  default     = "10.0.3.0/28"
}

variable "nva_private_ip" {
  description = "Static private IP assigned to the NVA NIC — must be within nva_subnet_cidr"
  type        = string
  default     = "10.0.3.4"
}

variable "kv_name" {
  description = "Globally unique Key Vault name (3-24 chars, alphanumeric and hyphens)"
  type        = string
}

variable "tenant_id" {
  description = "Azure AD tenant ID"
  type        = string
}

variable "admin_username" {
  description = "Local admin username for both Linux VMs"
  type        = string
  default     = "azureadmin"
}

variable "admin_ssh_public_key" {
  description = "SSH public key for VM authentication — no passwords"
  type        = string

}

variable "tags" {
  description = "Tags to be applied to all resources"
  type        = map(string)
  default = {
    environment = "dev"
    workload    = "zero-credential-workload-identity"
    managed_by  = "terraform"
  }
}
