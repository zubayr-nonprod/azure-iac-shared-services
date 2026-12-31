# main.tf
# Root module composition. Wire up child modules and resources here.

###### STORAGE ACCOUNTS #####


##### POSTGRESQL SERVERS #####

resource "azurerm_postgresql_flexible_server" "this" {
  name                = local.postgres_server_name
  resource_group_name = data.azurerm_resource_group.database.name
  location            = local.location

  version    = var.postgresql_version
  sku_name   = var.postgresql_sku
  storage_mb = var.postgresql_storage_mb

  backup_retention_days        = var.backup_retention_days
  geo_redundant_backup_enabled = false

  public_network_access_enabled = true

  authentication {
    active_directory_auth_enabled = true
    password_auth_enabled         = false
    tenant_id                     = data.azurerm_client_config.current.tenant_id
  }

  tags = local.common_tags
}

resource "azurerm_postgresql_flexible_server_database" "backstage" {
  name      = "backstage"
  server_id = azurerm_postgresql_flexible_server.this.id

  charset   = "UTF8"
  collation = "en_US.utf8"
}

resource "azurerm_postgresql_flexible_server_active_directory_administrator" "admin" {
  server_name         = azurerm_postgresql_flexible_server.this.name
  resource_group_name = data.azurerm_resource_group.database.name

  tenant_id      = data.azurerm_client_config.current.tenant_id
  object_id      = local.postgres_admin.object_id
  principal_name = local.postgres_admin.username
  principal_type = "User"
}

resource "azurerm_postgresql_flexible_server_firewall_rule" "aks" {
  for_each = data.azapi_resource.aks_outbound_ip

  name      = "allow-aks-${substr(md5(each.key), 0, 8)}"
  server_id = azurerm_postgresql_flexible_server.this.id

  start_ip_address = each.value.output.properties.ipAddress
  end_ip_address   = each.value.output.properties.ipAddress
}