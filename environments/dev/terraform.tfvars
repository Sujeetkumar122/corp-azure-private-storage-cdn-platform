environment         = "dev"
location            = "eastus2"
key_vault_sku       = "standard"
storage_replication = "LRS"

common_tags = {
  Environment = "dev"
  Project     = "Azure-Private-Storage-ZeroTrust"
  ManagedBy   = "Terraform"
  Compliance  = "Zero-Public-Access"
}

resource_groups = {
  "storage" = {
    name     = "rg-dev-corp-privst-eastus2-01"
    location = "eastus2"
  }
  "network" = {
    name     = "rg-dev-corp-privnet-eastus2-01"
    location = "eastus2"
  }
  "security" = {
    name     = "rg-dev-corp-privsec-eastus2-01"
    location = "eastus2"
  }
}

vnets = {
  "storage-vnet" = {
    name                = "vnet-dev-corp-storage-eastus2-01"
    location            = "eastus2"
    resource_group_name = "rg-dev-corp-privnet-eastus2-01"
    address_space       = ["10.130.0.0/16"]
  }
}

subnets = {
  "pep" = {
    name                = "snet-dev-private-endpoints-01"
    vnet_key            = "storage-vnet"
    resource_group_name = "rg-dev-corp-privnet-eastus2-01"
    prefix              = "10.130.1.0/24"
  }
}
