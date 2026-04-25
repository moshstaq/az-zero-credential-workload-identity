output "vm_id" {
  description = "Resource ID of the workload VM"
  value       = azurerm_linux_virtual_machine.workload.id
}

output "vm_private_ip" {
  description = "Private IP of the workload VM in snet-app"
  value       = azurerm_network_interface.workload.private_ip_address
}
