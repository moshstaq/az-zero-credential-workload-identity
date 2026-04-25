output "route_table_id" {
  description = "Resource ID of the data-access route table"
  value       = azurerm_route_table.dataaccess.id
}
