output "function_app_name" {
  value = azurerm_linux_function_app.func.name
}

output "event_grid_topic_endpoint" {
  value = azurerm_eventgrid_topic.eg.endpoint
}

output "logic_app_name" {
  value = azurerm_logic_app_workflow.logic.name
}
