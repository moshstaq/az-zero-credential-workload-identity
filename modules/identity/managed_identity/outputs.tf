output "principal_id" {
  description = "Object ID of the managed identity in Entra ID — used for RBAC assignment"
  value       = azurerm_user_assigned_identity.workload.principal_id
}

output "client_id" {
  description = "Client ID of the managed identity — used by Azure CLI on the VM to specify which identity to use"
  value       = azurerm_user_assigned_identity.workload.client_id
}

output "resource_id" {
  description = "Full resource ID — used to attach the identity to the workload VM"
  value       = azurerm_user_assigned_identity.workload.id
}
