output "key_vault_name" {
  value = azurerm_key_vault.kv.name
}

output "storage_account_name" {
  value = azurerm_storage_account.sa.name
}

output "uami_client_id" {
  value = azurerm_user_assigned_identity.uami.client_id
}

output "kv_private_endpoint_ip" {
  value = azurerm_private_endpoint.kv_pe.private_service_connection[0].private_ip_address
}

output "sa_private_endpoint_ip" {
  value = azurerm_private_endpoint.sa_pe.private_service_connection[0].private_ip_address
}
