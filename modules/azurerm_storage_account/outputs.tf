output "storage_account_ids" {
  description = "Map of Storage Account IDs"
  value       = { for k, v in azurerm_storage_account.sa : k => v.id }
}

output "storage_account_names" {
  description = "Map of Storage Account names"
  value       = { for k, v in azurerm_storage_account.sa : k => v.name }
}
