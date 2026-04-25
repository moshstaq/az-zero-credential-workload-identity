
resource "azurerm_subnet" "nva" {
  name                 = var.subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = var.vnet_name
  address_prefixes     = [var.subnet_cidr]

  # No NSG association — intentional. See design notes.
  # No service endpoints — NVA is purely a routing device.
  # No delegation — standard subnet.
}
