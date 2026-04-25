output "subnet_id" {
  description = "Resource ID of the NVA subnet — consumed by the NVA module"
  value       = azurerm_subnet.nva.id
}

output "subnet_name" {
  description = "Name of the NVA subnet"
  value       = azurerm_subnet.nva.name
}
