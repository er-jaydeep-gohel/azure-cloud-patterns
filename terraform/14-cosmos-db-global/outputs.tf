output "cosmos_db_endpoint" {
  value = azurerm_cosmosdb_account.db.endpoint
}

output "cosmos_db_primary_key" {
  value     = azurerm_cosmosdb_account.db.primary_key
  sensitive = true
}

output "cosmos_db_database_name" {
  value = azurerm_cosmosdb_sql_database.main.name
}

output "cosmos_db_container_name" {
  value = azurerm_cosmosdb_sql_container.items.name
}

output "uami_client_id" {
  value = azurerm_user_assigned_identity.uami.client_id
}
