variable "environment" {
  description = "Target deployment environment"
  type        = string
  default     = "prod"
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "eastus2"
}

variable "common_tags" {
  description = "Common baseline tags applied to resources"
  type        = map(string)
  default     = {}
}

variable "resource_groups" {
  description = "Map of resource groups to deploy"
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "vnets" {
  description = "Map of virtual networks to deploy"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    tags                = optional(map(string), {})
  }))
}

variable "subnets" {
  description = "Map of subnets to deploy"
  type = map(object({
    name                = string
    vnet_key            = string
    resource_group_name = string
    prefix              = string
  }))
  default = {}
}

variable "key_vault_sku" {
  description = "Key Vault SKU tier"
  type        = string
  default     = "premium"
}

variable "storage_replication" {
  description = "Storage Account replication type"
  type        = string
  default     = "GRS"
}
