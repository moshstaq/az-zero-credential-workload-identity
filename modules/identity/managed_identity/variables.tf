variable "name" {
  description = "Name of the User-Assigned Managed Identity"
  type        = string
  default     = "mi-workload-appdev"
}

variable "resource_group_name" {
  description = "Resource group to deploy the identity into"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}
