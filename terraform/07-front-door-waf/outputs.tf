output "front_door_endpoint" {
  value = azurerm_cdn_frontdoor_endpoint.fd_endpoint.host_name
}

output "app_gateway_public_ip" {
  value = azurerm_public_ip.pip.ip_address
}

output "web_app_hostname" {
  value = azurerm_linux_web_app.web.default_hostname
}
