# ── Key Vault ─────────────────────────────────────────────────────────────────

resource "azurerm_key_vault" "this" {
  name                = var.kv_name
  location            = var.location
  resource_group_name = var.resource_group_name
  tenant_id           = var.tenant_id
  sku_name            = "standard"

  # RBAC authorisation model — access policies are disabled.
  # All access is governed by Azure role assignments.
  rbac_authorization_enabled = true

  # Public network access disabled — the vault is only reachable
  # through the private endpoint in snet-data-access.
  public_network_access_enabled = false

  # Soft delete is mandatory in Azure and cannot be disabled.
  # 7 days is the minimum — keeps the lab clean on destroy.
  soft_delete_retention_days = 7

  # Purge protection disabled — allows immediate purge on destroy
  # without waiting for the retention period. Do not enable in production.
  purge_protection_enabled = false

  network_acls {
    # Default action is Deny — all traffic blocked unless it arrives
    # via the private endpoint. This works in conjunction with
    # public_network_access_enabled = false.
    default_action = "Deny"
    bypass         = "AzureServices"
  }
}

# ── Private Endpoint ──────────────────────────────────────────────────────────

resource "azurerm_private_endpoint" "kv" {
  name                = "pe-${var.kv_name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.subnet_id

  private_service_connection {
    name                           = "psc-${var.kv_name}"
    private_connection_resource_id = azurerm_key_vault.this.id
    subresource_names              = ["vault"]
    is_manual_connection           = false
  }

  # Linking the private endpoint to the DNS zone causes Azure to
  # automatically register an A record mapping the vault hostname
  # to the private endpoint's IP in snet-data-access.
  private_dns_zone_group {
    name                 = "dns-zone-group-kv"
    private_dns_zone_ids = [var.private_dns_zone_id]
  }
}

# ── RBAC Assignment ───────────────────────────────────────────────────────────

resource "azurerm_role_assignment" "kv_secrets_user" {
  scope                = azurerm_key_vault.this.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = var.managed_identity_principal_id

  # This role grants read-only access to secret values.
  # It does not grant the ability to create, update, or delete secrets.
  # Secret creation in this project is done by the deploying principal
  # (your user identity) which requires Key Vault Secrets Officer or higher.
}

# ── Diagnostic Settings ───────────────────────────────────────────────────────

resource "azurerm_monitor_diagnostic_setting" "kv" {
  name                       = "diag-${var.kv_name}"
  target_resource_id         = azurerm_key_vault.this.id
  log_analytics_workspace_id = var.log_analytics_workspace_id

  # AuditEvent captures every operation against the vault:
  # secret reads, writes, deletes, and access denied events.
  # This is the log category that produces the audit trail.
  enabled_log {
    category = "AuditEvent"
  }

  # AllMetrics captures vault availability and saturation metrics.
  enabled_metric {
    category = "AllMetrics"
  }
}

