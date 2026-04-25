variable "resource_group_name" {
  description = "Resource group to host the Private DNS Zone — should be rg-platform-connectivity"
  type        = string
}

variable "hub_vnet_id" {
  description = "Resource ID of vnet-hub — required for DNS zone link"
  type        = string
}

variable "app_dev_vnet_id" {
  description = "Resource ID of vnet-app-dev — workload VM resolves KV hostname through this link"
  type        = string
}

variable "data_access_vnet_id" {
  description = "Resource ID of vnet-data-access — private endpoint A record auto-registers through this link"
  type        = string
}
