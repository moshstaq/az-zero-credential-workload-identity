locals {
  cloud_init = base64encode(file("${path.module}/cloud-init.yaml"))
}

resource "azurerm_network_interface" "nva" {
  name                = "nic-${var.vm_name}"
  location            = var.location
  resource_group_name = var.resource_group_name

  # This is the Azure-level IP forwarding flag.
  # Without this, Azure SDN drops packets not addressed to this NIC's IP.
  ip_forwarding_enabled = true

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Static"
    private_ip_address            = var.private_ip_address

    # No public IP — NVA is never directly reachable from the internet.
    # Access for maintenance is via Azure Serial Console.
  }
}

resource "azurerm_linux_virtual_machine" "nva" {
  name                = var.vm_name
  location            = var.location
  resource_group_name = var.resource_group_name
  size                = var.vm_size
  admin_username      = var.admin_username

  # Password authentication disabled — SSH key only.
  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.nva.id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.admin_ssh_public_key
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

  # cloud-init base64 encoded — sets net.ipv4.ip_forward=1 at first boot.
  custom_data = local.cloud_init

  boot_diagnostics {
    storage_account_uri = var.boot_diagnostics_storage_uri
  }
}
