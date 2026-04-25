output "key_vault_id" {
  description = "Resource ID of the Key Vault"
  value       = azurerm_key_vault.this.id
}

output "key_vault_uri" {
  description = "URI of the Key Vault — used by workloads to construct secret URLs"
  value       = azurerm_key_vault.this.vault_uri
}

output "private_endpoint_ip" {
  description = "Private IP address of the Key Vault private endpoint in snet-data-access"
  value       = azurerm_private_endpoint.kv.private_service_connection[0].private_ip_address
}
