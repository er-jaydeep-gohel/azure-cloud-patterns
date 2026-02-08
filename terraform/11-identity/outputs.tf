output "azure_ad_app_id" {
  value = azuread_application.app.client_id
}

output "service_principal_id" {
  value = azuread_service_principal.sp.object_id
}

output "uami_client_id" {
  value = azurerm_user_assigned_identity.uami.client_id
}

output "key_vault_name" {
  value = azurerm_key_vault.kv.name
}

output "secret_name" {
  value = azurerm_key_vault_secret.sp_secret.name
}
