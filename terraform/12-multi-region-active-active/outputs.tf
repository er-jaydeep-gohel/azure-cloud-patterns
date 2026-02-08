output "traffic_manager_dns_name" {
  value = azurerm_traffic_manager_profile.tm.fqdn
}

output "primary_web_app_url" {
  value = "https://${azurerm_linux_web_app.web_primary.default_hostname}"
}

output "secondary_web_app_url" {
  value = "https://${azurerm_linux_web_app.web_secondary.default_hostname}"
}
