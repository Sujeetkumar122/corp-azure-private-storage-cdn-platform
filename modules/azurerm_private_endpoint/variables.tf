variable "private_endpoints" {
  description = "Map of Private Endpoints to deploy"
  type = map(object({
    name                           = string
    location                       = string
    resource_group_name            = string
    subnet_id                      = string
    private_connection_resource_id = string
    subresource_names              = list(string)
    private_dns_zone_ids           = list(string)
    tags                           = optional(map(string), {})
  }))
}
