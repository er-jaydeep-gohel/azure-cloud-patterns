output "iot_hub_name" {
  value = azurerm_iothub.hub.name
}

output "iot_hub_hostname" {
  value = azurerm_iothub.hub.hostname
}

output "dps_name" {
  value = azurerm_iothub_dps.dps.name
}

output "dps_id_scope" {
  value = azurerm_iothub_dps.dps.id_scope
}

output "stream_analytics_job_name" {
  value = azurerm_stream_analytics_job.asa.name
}
