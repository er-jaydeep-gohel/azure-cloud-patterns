data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "rg" {
  name     = local.rg_name
  location = var.location
}

# -------------------------------------------------------------------------
# User Assigned Managed Identity (UAMI)
# -------------------------------------------------------------------------
resource "azurerm_user_assigned_identity" "uami" {
  location            = azurerm_resource_group.rg.location
  name                = local.uami_name
  resource_group_name = azurerm_resource_group.rg.name
}

# -------------------------------------------------------------------------
# Storage Account (for IoT Hub Routing / ASA Checkpoints)
# -------------------------------------------------------------------------
resource "azurerm_storage_account" "st" {
  name                     = local.st_name
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "telemetry" {
  name                  = "telemetry"
  storage_account_name  = azurerm_storage_account.st.name
  container_access_type = "private"
}

# -------------------------------------------------------------------------
# Azure IoT Hub
# -------------------------------------------------------------------------
resource "azurerm_iothub" "hub" {
  name                = local.iot_hub_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  sku {
    name     = "S1"
    capacity = 1
  }

  identity {
    type = "SystemAssigned"
  }
}

# -------------------------------------------------------------------------
# Device Provisioning Service (DPS)
# -------------------------------------------------------------------------
resource "azurerm_iothub_dps" "dps" {
  name                = local.dps_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  sku {
    name     = "S1"
    capacity = 1
  }

  linked_hub {
    connection_string       = "HostName=${azurerm_iothub.hub.hostname};SharedAccessKeyName=iothubowner;SharedAccessKey=${[for p in azurerm_iothub.hub.shared_access_policy : p.primary_key if p.key_name == "iothubowner"][0]}"
    location                = azurerm_resource_group.rg.location
    apply_allocation_policy = true
  }
}

# -------------------------------------------------------------------------
# Azure Stream Analytics Job
# -------------------------------------------------------------------------
resource "azurerm_stream_analytics_job" "asa" {
  name                                     = local.asa_name
  resource_group_name                      = azurerm_resource_group.rg.name
  location                                 = azurerm_resource_group.rg.location
  compatibility_level                      = "1.2"
  data_locale                              = "en-US"
  events_late_arrival_max_delay_in_seconds = 60
  events_out_of_order_max_delay_in_seconds = 50
  events_out_of_order_policy               = "Adjust"
  output_error_policy                      = "Drop"
  streaming_units                          = 1

  transformation_query = <<QUERY
    SELECT
        *
    INTO
        [BlobOutput]
    FROM
        [IoTHubInput]
QUERY
}

# Note: Inputs and Outputs for ASA are often complex to define in Terraform 
# due to credential requirements. We define the job shell here.
