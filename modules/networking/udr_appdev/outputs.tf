output "route_table_id" {
  description = "Resource ID of the app-dev route table"
  value       = azurerm_route_table.appdev.id
}
