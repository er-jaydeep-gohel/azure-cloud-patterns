output "recovery_services_vault_name" {
  value = azurerm_recovery_services_vault.rsv.name
}

output "backup_policy_id" {
  value = azurerm_backup_policy_vm.daily_policy.id
}

output "storage_account_name" {
  value = azurerm_storage_account.st.name
}
