output "dns_zone_ids" {
  description = "Map of Private DNS Zone IDs"
  value       = { for k, v in azurerm_private_dns_zone.zone : k => v.id }
}
