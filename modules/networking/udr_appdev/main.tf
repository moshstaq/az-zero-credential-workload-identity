resource "azurerm_route_table" "appdev" {
  name                = "rt-snet-app"
  location            = var.location
  resource_group_name = var.resource_group_name

  # Disable BGP route propagation — this is a lab environment with no
  # on-premises gateway. Leaving this enabled in a hybrid environment
  # would allow gateway-learned routes to override your UDRs, which
  # produces unpredictable routing behaviour.
  bgp_route_propagation_enabled = false

  route {
    name                   = "route-to-data-access"
    address_prefix         = var.destination_cidr
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = var.nva_private_ip
  }
}

resource "azurerm_subnet_route_table_association" "appdev" {
  subnet_id      = var.subnet_id
  route_table_id = azurerm_route_table.appdev.id
}
