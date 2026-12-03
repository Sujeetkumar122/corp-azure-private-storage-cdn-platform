environment         = "prod"
location            = "eastus2"
key_vault_sku       = "premium"
storage_replication = "GRS"

common_tags = {
  Environment = "prod"
  Project     = "Azure-Private-Storage-ZeroTrust"
  ManagedBy   = "Terraform"
  Compliance  = "Zero-Public-Access"
  SLA         = "99.99-Geo-Redundant"
}

resource_groups = {
  "storage" = {
    name     = "rg-prod-corp-privst-eastus2-01"
    location = "eastus2"
  }
  "network" = {
    name     = "rg-prod-corp-privnet-eastus2-01"
    location = "eastus2"
  }
  "security" = {
    name     = "rg-prod-corp-privsec-eastus2-01"
    location = "eastus2"
  }
}

vnets = {
  "storage-vnet" = {
    name                = "vnet-prod-corp-storage-eastus2-01"
    location            = "eastus2"
    resource_group_name = "rg-prod-corp-privnet-eastus2-01"
    address_space       = ["10.140.0.0/16"]
  }
}

subnets = {
  "pep" = {
    name                = "snet-prod-private-endpoints-01"
    vnet_key            = "storage-vnet"
    resource_group_name = "rg-prod-corp-privnet-eastus2-01"
    prefix              = "10.140.1.0/24"
  }
}
