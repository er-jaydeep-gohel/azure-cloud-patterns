output "root_management_group_id" {
  value = azurerm_management_group.org_root.id
}

output "platform_management_group_id" {
  value = azurerm_management_group.platform.id
}

output "landing_zones_management_group_id" {
  value = azurerm_management_group.landing_zones.id
}
