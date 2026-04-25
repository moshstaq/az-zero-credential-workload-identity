# ── Hub ──────────────────────────────────────────────────────────────────────

data "azurerm_virtual_network" "hub" {
  name                = "vnet-hub"
  resource_group_name = "rg-platform-connectivity"
}

data "azurerm_resource_group" "connectivity" {
  name = "rg-platform-connectivity"
}

# ── App-dev spoke ─────────────────────────────────────────────────────────────

data "azurerm_virtual_network" "app_dev" {
  name                = "vnet-app-dev"
  resource_group_name = "rg-app-dev"
}

data "azurerm_subnet" "workload" {
  name                 = "snet-app"
  virtual_network_name = "vnet-app-dev"
  resource_group_name  = "rg-app-dev"
}

data "azurerm_resource_group" "app_dev" {
  name = "rg-app-dev"
}

# ── Data-access spoke ─────────────────────────────────────────────────────────

data "azurerm_virtual_network" "data_access" {
  name                = "vnet-data-access"
  resource_group_name = "rg-data-access"
}

data "azurerm_subnet" "data_access" {
  name                 = "snet-data-access"
  virtual_network_name = "vnet-data-access"
  resource_group_name  = "rg-data-access"
}

data "azurerm_resource_group" "data_access" {
  name = "rg-data-access"
}

# ── Management ────────────────────────────────────────────────────────────────

data "azurerm_log_analytics_workspace" "platform" {
  name                = "law-platform"
  resource_group_name = "rg-platform-management"
}

# ── State storage (boot diagnostics) ─────────────────────────────────────────

data "azurerm_storage_account" "tfstate" {
  name                = "sttfstate7tcl"
  resource_group_name = "rg-tfstate"
}
