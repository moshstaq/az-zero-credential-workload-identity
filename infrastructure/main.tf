module "hub_nva_subnet" {
  source = "../modules/networking/hub_nva_subnet"

  vnet_name           = data.azurerm_virtual_network.hub.name
  resource_group_name = data.azurerm_resource_group.connectivity.name
  subnet_cidr         = var.nva_subnet_cidr
  subnet_name         = "snet-nva"
}

locals {
  admin_ssh_public_key = file("${pathexpand("~/.ssh/azure-lab-vm.pub")}")
}
module "nva" {
  source = "../modules/networking/nva"

  resource_group_name          = data.azurerm_resource_group.connectivity.name
  location                     = var.location
  subnet_id                    = module.hub_nva_subnet.subnet_id
  private_ip_address           = var.nva_private_ip
  admin_username               = var.admin_username
  admin_ssh_public_key         = local.admin_ssh_public_key
  boot_diagnostics_storage_uri = data.azurerm_storage_account.tfstate.primary_blob_endpoint

  depends_on = [module.hub_nva_subnet]
}


module "udr_appdev" {
  source = "../modules/networking/udr_appdev"

  resource_group_name = data.azurerm_resource_group.app_dev.name
  location            = var.location
  nva_private_ip      = module.nva.nva_private_ip
  destination_cidr    = "10.2.0.0/16"
  subnet_id           = data.azurerm_subnet.workload.id

  depends_on = [module.nva]
}


module "udr_dataaccess" {
  source = "../modules/networking/udr_dataaccess"

  resource_group_name = data.azurerm_resource_group.data_access.name
  location            = var.location
  nva_private_ip      = module.nva.nva_private_ip
  destination_cidr    = "10.1.0.0/16"
  subnet_id           = data.azurerm_subnet.data_access.id

  depends_on = [module.nva]
}


module "managed_identity" {
  source = "../modules/identity/managed_identity"

  name                = "mi-workload-appdev"
  resource_group_name = data.azurerm_resource_group.app_dev.name
  location            = var.location
}


module "private_dns_kv" {
  source = "../modules/dns/private_dns_kv"

  resource_group_name = data.azurerm_resource_group.connectivity.name
  hub_vnet_id         = data.azurerm_virtual_network.hub.id
  app_dev_vnet_id     = data.azurerm_virtual_network.app_dev.id
  data_access_vnet_id = data.azurerm_virtual_network.data_access.id
}


module "keyvault" {
  source = "../modules/keyvault/vault"

  kv_name                       = var.kv_name
  resource_group_name           = data.azurerm_resource_group.data_access.name
  location                      = var.location
  tenant_id                     = var.tenant_id
  subnet_id                     = data.azurerm_subnet.data_access.id
  private_dns_zone_id           = module.private_dns_kv.dns_zone_id
  managed_identity_principal_id = module.managed_identity.principal_id
  log_analytics_workspace_id    = data.azurerm_log_analytics_workspace.platform.id

  depends_on = [
    module.private_dns_kv,
    module.managed_identity
  ]
}

module "workload_vm" {
  source = "../modules/compute/workload_vm"

  resource_group_name          = data.azurerm_resource_group.app_dev.name
  location                     = var.location
  subnet_id                    = data.azurerm_subnet.workload.id
  admin_username               = var.admin_username
  admin_ssh_public_key         = local.admin_ssh_public_key
  managed_identity_resource_id = module.managed_identity.resource_id
  managed_identity_client_id   = module.managed_identity.client_id
  boot_diagnostics_storage_uri = data.azurerm_storage_account.tfstate.primary_blob_endpoint
  key_vault_uri                = module.keyvault.key_vault_uri

  depends_on = [
    module.managed_identity,
    module.keyvault,
    module.udr_appdev
  ]
}
