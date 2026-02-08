data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "rg" {
  name     = local.rg_name
  location = var.region_primary
}

# -------------------------------------------------------------------------
# Primary Region (Active)
# -------------------------------------------------------------------------
resource "azurerm_service_plan" "asp_primary" {
  name                = local.asp_primary_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.region_primary
  os_type             = "Linux"
  sku_name            = "B1"
}

resource "azurerm_linux_web_app" "web_primary" {
  name                = local.webapp_primary_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.region_primary
  service_plan_id     = azurerm_service_plan.asp_primary.id

  site_config {
    application_stack {
      python_version = "3.9"
    }
  }

  app_settings = {
    "REGION_NAME" = "Primary (Active) - ${var.region_primary}"
  }
}

# -------------------------------------------------------------------------
# Secondary Region (Passive/Standby)
# -------------------------------------------------------------------------
resource "azurerm_service_plan" "asp_secondary" {
  name                = local.asp_secondary_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.region_secondary
  os_type             = "Linux"
  sku_name            = "B1"
}

resource "azurerm_linux_web_app" "web_secondary" {
  name                = local.webapp_secondary_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.region_secondary
  service_plan_id     = azurerm_service_plan.asp_secondary.id

  site_config {
    application_stack {
      python_version = "3.9"
    }
  }

  app_settings = {
    "REGION_NAME" = "Secondary (Passive) - ${var.region_secondary}"
  }
}

# -------------------------------------------------------------------------
# Traffic Manager (Priority Routing)
# -------------------------------------------------------------------------
resource "azurerm_traffic_manager_profile" "tm" {
  name                   = local.tm_name
  resource_group_name    = azurerm_resource_group.rg.name
  traffic_routing_method = "Priority"

  dns_config {
    relative_name = local.tm_name
    ttl           = 60
  }

  monitor_config {
    protocol                     = "HTTPS"
    port                         = 443
    path                         = "/"
    interval_in_seconds          = 30
    timeout_in_seconds           = 9
    tolerated_number_of_failures = 3
  }
}

resource "azurerm_traffic_manager_azure_endpoint" "tm_primary" {
  name               = "primary-endpoint"
  profile_id         = azurerm_traffic_manager_profile.tm.id
  target_resource_id = azurerm_linux_web_app.web_primary.id
  priority           = 1 # Higher priority (lower number)
  weight             = 100
}

resource "azurerm_traffic_manager_azure_endpoint" "tm_secondary" {
  name               = "secondary-endpoint"
  profile_id         = azurerm_traffic_manager_profile.tm.id
  target_resource_id = azurerm_linux_web_app.web_secondary.id
  priority           = 2 # Lower priority (higher number)
  weight             = 100
}
