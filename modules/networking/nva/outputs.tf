output "nva_private_ip" {
  description = "Static private IP of the NVA — used as next-hop in UDR modules"
  value       = azurerm_network_interface.nva.private_ip_address
}

output "nva_vm_id" {
  description = "Resource ID of the NVA VM"
  value       = azurerm_linux_virtual_machine.nva.id
}
