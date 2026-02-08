locals {
  # Base name: [project]-[env]-[cloud]-[region]-[app]
  base_name = lower(replace("${var.project_name}-${var.environment}-${var.cloud_provider}-${var.region_short}-${var.app_name}", "/[^a-zA-Z0-9-]/", ""))

  # ======================================================================================
  # Resource Naming with Validation (Length & Case)
  # ======================================================================================

  # Resource Group: Max 90 chars
  rg_name_raw = "${local.base_name}-rg"
  rg_name     = substr(local.rg_name_raw, 0, 90)

  # User Assigned Identity: Max 128 chars
  uami_name_raw = "${local.base_name}-uami"
  uami_name     = substr(local.uami_name_raw, 0, 128)

  # Key Vault: Max 24 chars, alphanumeric, hyphens. Must start with letter.
  # We might need to truncate significantly or use a shorter suffix.
  # Strategy: Take first 18 chars of base, add -kv-suffix
  kv_name_raw = "${substr(replace(local.base_name, "-", ""), 0, 18)}-kv"
  kv_name     = lower(substr(local.kv_name_raw, 0, 24))

  # SQL Server: Max 63 chars, lowercase, alphanumeric, hyphens
  sql_server_name_raw = "${local.base_name}-sql"
  sql_server_name     = lower(substr(local.sql_server_name_raw, 0, 63))

  # SQL Database: Max 128 chars
  sql_db_name_raw = "${local.base_name}-sqldb"
  sql_db_name     = substr(local.sql_db_name_raw, 0, 128)

  # App Service Plan: Max 40 chars
  asp_name_raw = "${local.base_name}-asp"
  asp_name     = substr(local.asp_name_raw, 0, 40)

  # Web App: Max 60 chars
  web_app_name_raw = "${local.base_name}-web"
  web_app_name     = substr(local.web_app_name_raw, 0, 60)

  # Log Analytics: Max 63 chars
  law_name_raw = "${local.base_name}-law"
  law_name     = substr(local.law_name_raw, 0, 63)

  # App Insights: Max 260 chars
  app_insights_name_raw = "${local.base_name}-ai"
  app_insights_name     = substr(local.app_insights_name_raw, 0, 260)
}
