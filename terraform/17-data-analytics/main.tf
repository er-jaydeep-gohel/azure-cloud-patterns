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
# Azure Data Lake Storage Gen2 (ADLS)
# -------------------------------------------------------------------------
resource "azurerm_storage_account" "adls" {
  name                     = local.st_name
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  is_hns_enabled           = true
}

resource "azurerm_storage_data_lake_gen2_filesystem" "fs" {
  name               = "synapse-data"
  storage_account_id = azurerm_storage_account.adls.id
}

# Role Assignment: Grant UAMI access to ADLS
resource "azurerm_role_assignment" "uami_adls_contributor" {
  scope                = azurerm_storage_account.adls.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_user_assigned_identity.uami.principal_id
}

# -------------------------------------------------------------------------
# Azure Synapse Workspace
# -------------------------------------------------------------------------
resource "azurerm_synapse_workspace" "syn" {
  name                                 = local.syn_name
  resource_group_name                  = azurerm_resource_group.rg.name
  location                             = azurerm_resource_group.rg.location
  storage_data_lake_gen2_filesystem_id = azurerm_storage_data_lake_gen2_filesystem.fs.id
  sql_administrator_login              = var.sql_admin_login
  sql_administrator_login_password     = var.sql_admin_password

  identity {
    type = "SystemAssigned"
  }
}

# Role Assignment: Grant Synapse MSI access to ADLS
resource "azurerm_role_assignment" "syn_adls_contributor" {
  scope                = azurerm_storage_account.adls.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_synapse_workspace.syn.identity[0].principal_id
}

# -------------------------------------------------------------------------
# Synapse SQL Pool (Dedicated)
# -------------------------------------------------------------------------
resource "azurerm_synapse_sql_pool" "sql" {
  name                 = local.sql_pool_name
  synapse_workspace_id = azurerm_synapse_workspace.syn.id
  sku_name             = "DW100c"
  create_mode          = "Default"
}

# -------------------------------------------------------------------------
# Synapse Spark Pool
# -------------------------------------------------------------------------
resource "azurerm_synapse_spark_pool" "spark" {
  name                 = local.spark_pool_name
  synapse_workspace_id = azurerm_synapse_workspace.syn.id
  node_size_family     = "MemoryOptimized"
  node_size            = "Small"
  cache_size           = 100

  auto_scale {
    max_node_count = 3
    min_node_count = 3
  }

  auto_pause {
    delay_in_minutes = 15
  }
}

# -------------------------------------------------------------------------
# Firewall Rule (Allow Azure Services)
# -------------------------------------------------------------------------
resource "azurerm_synapse_firewall_rule" "allow_azure" {
  name                 = "AllowAllWindowsAzureIps"
  synapse_workspace_id = azurerm_synapse_workspace.syn.id
  start_ip_address     = "0.0.0.0"
  end_ip_address       = "0.0.0.0"
}
