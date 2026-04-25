variable "resource_group_name" {
  description = "Resource group containing snet-data-access"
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
  description = "Address space of vnet-app-dev — return traffic to this range routes via NVA"
  type        = string
  default     = "10.1.0.0/16"
}

variable "subnet_id" {
  description = "Resource ID of snet-data-access in vnet-data-access"
  type        = string
}
