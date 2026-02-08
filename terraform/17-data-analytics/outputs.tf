output "synapse_workspace_name" {
  value = azurerm_synapse_workspace.syn.name
}

output "synapse_sql_endpoint" {
  value = azurerm_synapse_workspace.syn.connectivity_endpoints["sql"]
}

output "synapse_sql_ondemand_endpoint" {
  value = azurerm_synapse_workspace.syn.connectivity_endpoints["sqlOnDemand"]
}

output "synapse_dev_endpoint" {
  value = azurerm_synapse_workspace.syn.connectivity_endpoints["dev"]
}

output "uami_client_id" {
  value = azurerm_user_assigned_identity.uami.client_id
}
