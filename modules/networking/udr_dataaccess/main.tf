resource "azurerm_route_table" "dataaccess" {
  name                = "rt-snet-data-access"
  location            = var.location
  resource_group_name = var.resource_group_name

  # BGP propagation disabled for the same reason as the app-dev route table.
  # No on-premises gateway in this environment. Consistent behaviour
  # across both spoke route tables is deliberate.
  bgp_route_propagation_enabled = false

  route {
    name                   = "route-to-app-dev"
    address_prefix         = var.destination_cidr
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = var.nva_private_ip
  }
}

resource "azurerm_subnet_route_table_association" "dataaccess" {
  subnet_id      = var.subnet_id
  route_table_id = azurerm_route_table.dataaccess.id
}
