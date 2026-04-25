variable "vnet_name" {
  description = "Name of the hub VNet to place the NVA subnet in"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the hub VNet"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR block for the NVA subnet — must not overlap existing hub subnets"
  type        = string
}

variable "subnet_name" {
  description = "Name of the NVA subnet"
  type        = string
  default     = "snet-nva"
}
