variable "resource_group_name" {
  description = "Resource group containing snet-app"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "nva_private_ip" {
  description = "Static private IP of the NVA — used as next-hop address"
  type        = string
}

variable "destination_cidr" {
  description = "Address space of vnet-data-access — traffic to this range routes via NVA"
  type        = string
  default     = "10.2.0.0/16"
}

variable "subnet_id" {
  description = "Resource ID of snet-app in vnet-app-dev"
  type        = string
}
