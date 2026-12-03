resource "azurerm_private_dns_zone" "zone" {
  for_each = var.private_dns_zones

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  tags                = each.value.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "link" {
  for_each = var.vnet_links

  name                  = each.value.name
  private_dns_zone_name = azurerm_private_dns_zone.zone[each.value.zone_key].name
  resource_group_name   = each.value.resource_group_name
  virtual_network_id    = each.value.virtual_network_id
  registration_enabled  = each.value.registration_enabled
  tags                  = each.value.tags
}
