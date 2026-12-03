output "resource_group_names" {
  description = "Names of provisioned resource groups"
  value       = { for k, v in azurerm_resource_group.rg : k => v.name }
}

output "resource_group_ids" {
  description = "IDs of provisioned resource groups"
  value       = { for k, v in azurerm_resource_group.rg : k => v.id }
}
