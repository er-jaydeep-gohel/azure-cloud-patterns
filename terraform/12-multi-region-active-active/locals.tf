locals {
  # Base name: [project]-[env]-[cloud]-[app]
  base_name = lower(replace("${var.project_name}-${var.environment}-${var.cloud_provider}-${var.app_name}", "/[^a-zA-Z0-9-]/", ""))

  # ======================================================================================
  # Resource Naming with Validation (Length & Case)
  # ======================================================================================

  # Resource Group: Max 90 chars
  rg_name_raw = "${local.base_name}-rg"
  rg_name     = substr(local.rg_name_raw, 0, 90)

  # Traffic Manager Profile: Max 63 chars, alphanumeric and hyphens
  tm_name_raw = "${local.base_name}-tm"
  tm_name     = substr(local.tm_name_raw, 0, 63)

  # Primary Region Resources
  asp_primary_name_raw = "${local.base_name}-${var.region_primary}-asp"
  asp_primary_name     = substr(local.asp_primary_name_raw, 0, 40)

  webapp_primary_name_raw = "${local.base_name}-${var.region_primary}-web"
  webapp_primary_name     = substr(local.webapp_primary_name_raw, 0, 60)

  # Secondary Region Resources
  asp_secondary_name_raw = "${local.base_name}-${var.region_secondary}-asp"
  asp_secondary_name     = substr(local.asp_secondary_name_raw, 0, 40)

  webapp_secondary_name_raw = "${local.base_name}-${var.region_secondary}-web"
  webapp_secondary_name     = substr(local.webapp_secondary_name_raw, 0, 60)
}
