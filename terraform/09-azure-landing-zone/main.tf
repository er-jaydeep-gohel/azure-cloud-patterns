data "azurerm_client_config" "current" {}

# -------------------------------------------------------------------------
# Management Groups Hierarchy
# -------------------------------------------------------------------------
resource "azurerm_management_group" "org_root" {
  name         = var.root_id
  display_name = var.root_name
}

resource "azurerm_management_group" "platform" {
  name                       = local.platform_id
  display_name               = "Platform"
  parent_management_group_id = azurerm_management_group.org_root.id
}

resource "azurerm_management_group" "landing_zones" {
  name                       = local.landing_zones_id
  display_name               = "Landing Zones"
  parent_management_group_id = azurerm_management_group.org_root.id
}

resource "azurerm_management_group" "sandbox" {
  name                       = local.sandbox_id
  display_name               = "Sandbox"
  parent_management_group_id = azurerm_management_group.org_root.id
}

# -------------------------------------------------------------------------
# Policy Definition (Allowed Locations)
# -------------------------------------------------------------------------
resource "azurerm_policy_definition" "allowed_locations" {
  name         = "allowed-locations"
  policy_type  = "Custom"
  mode         = "Indexed"
  display_name = "Allowed Locations"
  description  = "This policy enables you to restrict the locations your organization can specify when deploying resources."

  management_group_id = azurerm_management_group.org_root.id

  metadata = <<METADATA
    {
      "category": "General"
    }
METADATA

  policy_rule = <<POLICY_RULE
    {
      "if": {
        "not": {
          "field": "location",
          "in": "[parameters('listOfAllowedLocations')]"
        }
      },
      "then": {
        "effect": "deny"
      }
    }
POLICY_RULE

  parameters = <<PARAMETERS
    {
      "listOfAllowedLocations": {
        "type": "Array",
        "metadata": {
          "description": "The list of locations that can be specified when deploying resources.",
          "displayName": "Allowed locations",
          "strongType": "location"
        }
      }
    }
PARAMETERS
}

# -------------------------------------------------------------------------
# Policy Assignment
# -------------------------------------------------------------------------
resource "azurerm_management_group_policy_assignment" "allowed_locations_assignment" {
  name                 = "assign-allowed-locations"
  policy_definition_id = azurerm_policy_definition.allowed_locations.id
  management_group_id  = azurerm_management_group.org_root.id
  description          = "Policy Assignment for Allowed Locations"
  display_name         = "Allowed Locations Assignment"

  parameters = <<PARAMETERS
    {
      "listOfAllowedLocations": {
        "value": ${jsonencode(var.allowed_locations)}
      }
    }
PARAMETERS
}
