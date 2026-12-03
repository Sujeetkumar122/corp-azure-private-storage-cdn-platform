# ==============================================================================
# Azure Private Storage & Private Endpoint Orchestration - Development
# ==============================================================================

module "resource_groups" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "virtual_networks" {
  source     = "../../modules/azurerm_virtual_network"
  vnets      = var.vnets
  subnets    = var.subnets
  depends_on = [module.resource_groups]
}

module "private_dns" {
  source = "../../modules/azurerm_private_dns"
  private_dns_zones = {
    "blob" = {
      name                = "privatelink.blob.core.windows.net"
      resource_group_name = module.resource_groups.resource_group_names["network"]
      tags                = var.common_tags
    }
  }
  vnet_links = {
    "blob-link" = {
      name                 = "link-vnet-${var.environment}-blob"
      zone_key             = "blob"
      resource_group_name  = module.resource_groups.resource_group_names["network"]
      virtual_network_id   = module.virtual_networks.vnet_ids["storage-vnet"]
      registration_enabled = false
      tags                 = var.common_tags
    }
  }
  depends_on = [module.virtual_networks]
}

module "storage_account" {
  source = "../../modules/azurerm_storage_account"
  storage_accounts = {
    "corp-data" = {
      name                          = "st${var.environment}corpprivdata01"
      resource_group_name           = module.resource_groups.resource_group_names["storage"]
      location                      = var.location
      account_tier                  = "Standard"
      account_replication_type      = var.storage_replication
      public_network_access_enabled = false
      tags                          = var.common_tags
    }
  }
  containers = {
    "artifacts" = {
      name                  = "artifacts"
      storage_account_key   = "corp-data"
      container_access_type = "private"
    }
    "backups" = {
      name                  = "backups"
      storage_account_key   = "corp-data"
      container_access_type = "private"
    }
  }
  depends_on = [module.resource_groups]
}

module "private_endpoint" {
  source = "../../modules/azurerm_private_endpoint"
  private_endpoints = {
    "blob-pe" = {
      name                           = "pe-${var.environment}-corp-blob-01"
      location                       = var.location
      resource_group_name            = module.resource_groups.resource_group_names["network"]
      subnet_id                      = module.virtual_networks.subnet_ids["pep"]
      private_connection_resource_id = module.storage_account.storage_account_ids["corp-data"]
      subresource_names              = ["blob"]
      private_dns_zone_ids           = [module.private_dns.dns_zone_ids["blob"]]
      tags                           = var.common_tags
    }
  }
  depends_on = [module.storage_account, module.private_dns]
}

module "key_vault" {
  source = "../../modules/azurerm_key_vault"
  key_vaults = {
    "sec-kv" = {
      name                       = "kv-${var.environment}-privst-01"
      location                   = var.location
      resource_group_name        = module.resource_groups.resource_group_names["security"]
      tenant_id                  = data.azurerm_client_config.current.tenant_id
      sku_name                   = var.key_vault_sku
      soft_delete_retention_days = 7
      purge_protection_enabled   = false
      tags                       = var.common_tags
    }
  }
  depends_on = [module.resource_groups]
}
