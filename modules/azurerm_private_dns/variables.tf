variable "private_dns_zones" {
  description = "Map of Private DNS Zones"
  type = map(object({
    name                = string
    resource_group_name = string
    tags                = optional(map(string), {})
  }))
}

variable "vnet_links" {
  description = "Map of Virtual Network links for Private DNS"
  type = map(object({
    name                 = string
    zone_key             = string
    resource_group_name  = string
    virtual_network_id   = string
    registration_enabled = optional(bool, false)
    tags                 = optional(map(string), {})
  }))
  default = {}
}
