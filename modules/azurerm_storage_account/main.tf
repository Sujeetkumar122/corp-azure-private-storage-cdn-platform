resource "azurerm_storage_account" "sa" {
  for_each = var.storage_accounts

  name                          = each.value.name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  account_tier                  = each.value.account_tier
  account_replication_type      = each.value.account_replication_type
  min_tls_version               = "TLS1_2"
  public_network_access_enabled = each.value.public_network_access_enabled

  blob_properties {
    delete_retention_policy {
      days = 7
    }
  }

  tags = each.value.tags
}

resource "azurerm_storage_container" "container" {
  for_each = var.containers

  name                  = each.value.name
  storage_account_name  = azurerm_storage_account.sa[each.value.storage_account_key].name
  container_access_type = each.value.container_access_type
}
