output "adls_endpoint" {
  value = azurerm_storage_account.adls.primary_dfs_endpoint
}

output "adls_filesystem_name" {
  value = azurerm_storage_data_lake_gen2_filesystem.fs.name
}

output "adf_name" {
  value = azurerm_data_factory.adf.name
}

output "databricks_workspace_url" {
  value = "https://${azurerm_databricks_workspace.dbw.workspace_url}"
}

output "uami_client_id" {
  value = azurerm_user_assigned_identity.uami.client_id
}
