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
  is_hns_enabled           = true # Hierarchical Namespace for ADLS Gen2
}

resource "azurerm_storage_data_lake_gen2_filesystem" "fs" {
  name               = "raw-data"
  storage_account_id = azurerm_storage_account.adls.id
}

# Role Assignment: Grant UAMI access to ADLS
resource "azurerm_role_assignment" "uami_adls_contributor" {
  scope                = azurerm_storage_account.adls.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_user_assigned_identity.uami.principal_id
}

# -------------------------------------------------------------------------
# Azure Data Factory (ADF)
# -------------------------------------------------------------------------
resource "azurerm_data_factory" "adf" {
  name                = local.adf_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  identity {
    type = "SystemAssigned"
  }
}

# Role Assignment: Grant ADF System Identity access to ADLS
resource "azurerm_role_assignment" "adf_adls_contributor" {
  scope                = azurerm_storage_account.adls.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_data_factory.adf.identity[0].principal_id
}

# -------------------------------------------------------------------------
# Azure Databricks Workspace
# -------------------------------------------------------------------------
resource "azurerm_databricks_workspace" "dbw" {
  name                = local.dbw_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  sku                 = "standard"
}
