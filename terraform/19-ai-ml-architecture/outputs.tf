output "aml_workspace_name" {
  value = azurerm_machine_learning_workspace.aml.name
}

output "aml_workspace_id" {
  value = azurerm_machine_learning_workspace.aml.id
}

output "aml_workspace_private_ip" {
  value = azurerm_private_endpoint.pe_aml.private_service_connection[0].private_ip_address
}

output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}
