resource "azurerm_private_dns_zone" "kv" {
  name                = "privatelink.vaultcore.azure.net"
  resource_group_name = var.resource_group_name
}

resource "azurerm_private_dns_zone_virtual_network_link" "hub" {
  name                  = "link-hub"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.kv.name
  virtual_network_id    = var.hub_vnet_id

  # registration_enabled = false — auto-registration is for VM hostnames,
  # not for private endpoint A records. Private endpoints register their
  # own A records regardless of this setting. Enabling it here would cause
  # VM hostnames in the hub to be registered in this zone, which is not
  # what you want for a Key Vault DNS zone.
  registration_enabled = false
}

resource "azurerm_private_dns_zone_virtual_network_link" "app_dev" {
  name                  = "link-app-dev"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.kv.name
  virtual_network_id    = var.app_dev_vnet_id
  registration_enabled  = false
}

resource "azurerm_private_dns_zone_virtual_network_link" "data_access" {
  name                  = "link-data-access"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.kv.name
  virtual_network_id    = var.data_access_vnet_id
  registration_enabled  = false
}
