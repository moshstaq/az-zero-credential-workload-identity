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
