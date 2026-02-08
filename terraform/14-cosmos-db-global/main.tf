resource "azurerm_resource_group" "rg" {
  name     = local.rg_name
  location = var.location
}

resource "azurerm_user_assigned_identity" "uami" {
  location            = azurerm_resource_group.rg.location
  name                = "${local.cosmos_name}-uami"
  resource_group_name = azurerm_resource_group.rg.name
}

# -------------------------------------------------------------------------
# Cosmos DB Account (Global Distribution)
# -------------------------------------------------------------------------
resource "azurerm_cosmosdb_account" "db" {
  name                = local.cosmos_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  offer_type          = "Standard"
  kind                = "GlobalDocumentDB" # SQL API

  automatic_failover_enabled = true

  consistency_policy {
    consistency_level       = "Session"
    max_interval_in_seconds = 5
    max_staleness_prefix    = 100
  }

  # Primary Region (Write)
  geo_location {
    location          = var.location
    failover_priority = 0
  }

  # Secondary Region (Read)
  geo_location {
    location          = var.failover_location
    failover_priority = 1
  }
}

# -------------------------------------------------------------------------
# Cosmos DB RBAC (Data Plane Access)
# -------------------------------------------------------------------------
resource "azurerm_cosmosdb_sql_role_assignment" "uami_access" {
  resource_group_name = azurerm_resource_group.rg.name
  account_name        = azurerm_cosmosdb_account.db.name
  role_definition_id  = "${azurerm_cosmosdb_account.db.id}/sqlRoleDefinitions/00000000-0000-0000-0000-000000000002" # Built-in Data Contributor
  principal_id        = azurerm_user_assigned_identity.uami.principal_id
  scope               = azurerm_cosmosdb_account.db.id
}

# -------------------------------------------------------------------------
# Cosmos DB Database & Container
# -------------------------------------------------------------------------
resource "azurerm_cosmosdb_sql_database" "main" {
  name                = "ToDoList"
  resource_group_name = azurerm_resource_group.rg.name
  account_name        = azurerm_cosmosdb_account.db.name
}

resource "azurerm_cosmosdb_sql_container" "items" {
  name                = "Items"
  resource_group_name = azurerm_resource_group.rg.name
  account_name        = azurerm_cosmosdb_account.db.name
  database_name       = azurerm_cosmosdb_sql_database.main.name
  partition_key_paths = ["/category"]
  throughput          = 400
}
