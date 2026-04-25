output "dns_zone_id" {
  description = "Resource ID of the Private DNS Zone — consumed by the private endpoint module"
  value       = azurerm_private_dns_zone.kv.id
}

output "dns_zone_name" {
  description = "Name of the Private DNS Zone"
  value       = azurerm_private_dns_zone.kv.name
}
