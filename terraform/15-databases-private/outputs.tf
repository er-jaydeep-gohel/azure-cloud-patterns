output "sql_server_fqdn" {
  value = azurerm_mssql_server.sql.fully_qualified_domain_name
}

output "mysql_server_fqdn" {
  value = azurerm_mysql_flexible_server.mysql.fqdn
}

output "postgres_server_fqdn" {
  value = azurerm_postgresql_flexible_server.psql.fqdn
}

output "vm_public_ip" {
  value = azurerm_public_ip.vm_pip.ip_address
}

output "uami_client_id" {
  value = azurerm_user_assigned_identity.uami.client_id
}
