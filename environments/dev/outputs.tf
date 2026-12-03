output "storage_account_ids" {
  description = "IDs of Storage Accounts"
  value       = module.storage_account.storage_account_ids
}

output "private_endpoint_ids" {
  description = "IDs of Private Endpoints"
  value       = module.private_endpoint.private_endpoint_ids
}

output "key_vault_uri" {
  description = "URI of Security Key Vault"
  value       = module.key_vault.key_vault_uris["sec-kv"]
}
