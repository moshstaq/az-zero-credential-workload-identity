locals {
  cloud_init = base64encode(templatefile("${path.module}/cloud-init.yaml", {
    managed_identity_client_id = var.managed_identity_client_id
    key_vault_uri              = var.key_vault_uri
  }))
}

# ── NSG ───────────────────────────────────────────────────────────────────────

data "azurerm_network_security_group" "workload" {
  name                = "nsg-snet-app"
  resource_group_name = var.resource_group_name
}

resource "azurerm_network_security_rule" "allow_https_to_data_access" {
  name                        = "allow-https-to-data-access"
  priority                    = 100
  direction                   = "Outbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "*"
  destination_address_prefix  = "10.2.0.0/16"
  resource_group_name         = var.resource_group_name
  network_security_group_name = data.azurerm_network_security_group.workload.name
}

resource "azurerm_network_security_rule" "allow_imds" {
  name                        = "allow-imds"
  priority                    = 110
  direction                   = "Outbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  source_address_prefix       = "*"
  destination_address_prefix  = "169.254.169.254/32"
  resource_group_name         = var.resource_group_name
  network_security_group_name = data.azurerm_network_security_group.workload.name
}



# ── NIC ───────────────────────────────────────────────────────────────────────

resource "azurerm_network_interface" "workload" {
  name                = "nic-${var.vm_name}"
  location            = var.location
  resource_group_name = var.resource_group_name

  # IP forwarding is NOT enabled here — this VM receives packets
  # for its own IP only. Contrast with the NVA NIC in Step 3.
  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"

    # No public IP — access via Azure Run Command only.
  }
}

# ── VM ────────────────────────────────────────────────────────────────────────

resource "azurerm_linux_virtual_machine" "workload" {
  name                = var.vm_name
  location            = var.location
  resource_group_name = var.resource_group_name
  size                = var.vm_size
  admin_username      = var.admin_username

  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.workload.id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.admin_ssh_public_key
  }

  # Attach the User-Assigned Managed Identity.
  # The identity block tells Azure to make this identity available
  # through IMDS on this VM. Without this block, calls to IMDS
  # return no identity and token acquisition fails.
  identity {
    type         = "UserAssigned"
    identity_ids = [var.managed_identity_resource_id]
  }

  os_disk {
    name                 = "osdisk-${var.vm_name}"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  # cloud-init installs azure-cli and writes validate.sh
  custom_data = local.cloud_init

  boot_diagnostics {
    storage_account_uri = var.boot_diagnostics_storage_uri
  }
}
