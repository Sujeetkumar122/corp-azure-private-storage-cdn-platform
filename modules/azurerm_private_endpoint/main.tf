resource "azurerm_private_endpoint" "pe" {
  for_each = var.private_endpoints

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  subnet_id           = each.value.subnet_id

  private_service_connection {
    name                           = "psc-${each.value.name}"
    private_connection_resource_id = each.value.private_connection_resource_id
    subresource_names              = each.value.subresource_names
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "dns-group-${each.value.name}"
    private_dns_zone_ids = each.value.private_dns_zone_ids
  }

  tags = each.value.tags
}
