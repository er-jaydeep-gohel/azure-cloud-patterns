output "apim_gateway_url" {
  value = azurerm_api_management.apim.gateway_url
}

output "function_app_name" {
  value = azurerm_linux_function_app.func.name
}
