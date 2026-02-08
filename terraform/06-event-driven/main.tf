data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "rg" {
  name     = local.rg_name
  location = var.location
}

# -------------------------------------------------------------------------
# Storage Account (Required for Function App)
# -------------------------------------------------------------------------
resource "azurerm_storage_account" "sa" {
  name                     = local.sa_name
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

# -------------------------------------------------------------------------
# Application Insights & Log Analytics
# -------------------------------------------------------------------------
resource "azurerm_log_analytics_workspace" "law" {
  name                = local.law_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_application_insights" "appinsights" {
  name                = local.app_insights_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  workspace_id        = azurerm_log_analytics_workspace.law.id
  application_type    = "web"
}

# -------------------------------------------------------------------------
# Service Bus Namespace & Queue
# -------------------------------------------------------------------------
resource "azurerm_servicebus_namespace" "sb" {
  name                = local.sb_namespace_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  sku                 = "Standard"
}

resource "azurerm_servicebus_queue" "queue" {
  name         = local.sb_queue_name
  namespace_id = azurerm_servicebus_namespace.sb.id
}

# -------------------------------------------------------------------------
# Event Grid Topic & Subscription
# -------------------------------------------------------------------------
resource "azurerm_eventgrid_topic" "eg" {
  name                = local.eg_topic_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

resource "azurerm_eventgrid_event_subscription" "eg_sub" {
  name  = "to-service-bus"
  scope = azurerm_eventgrid_topic.eg.id

  service_bus_queue_endpoint_id = azurerm_servicebus_queue.queue.id
}

# -------------------------------------------------------------------------
# Function App (Consumption Plan)
# -------------------------------------------------------------------------
resource "azurerm_service_plan" "asp" {
  name                = local.asp_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  os_type             = "Linux"
  sku_name            = "Y1" # Consumption
}

resource "azurerm_linux_function_app" "func" {
  name                = local.func_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  storage_account_name       = azurerm_storage_account.sa.name
  storage_account_access_key = azurerm_storage_account.sa.primary_access_key
  service_plan_id            = azurerm_service_plan.asp.id

  site_config {
    application_stack {
      python_version = "3.9"
    }
    application_insights_key = azurerm_application_insights.appinsights.instrumentation_key
  }

  app_settings = {
    "FUNCTIONS_WORKER_RUNTIME" = "python"
    "SERVICEBUS_CONNECTION"    = azurerm_servicebus_namespace.sb.default_primary_connection_string
    "SERVICEBUS_QUEUE_NAME"    = azurerm_servicebus_queue.queue.name
  }
}
