locals {
  # Base name: [project]-[env]-[cloud]-[app]
  base_name = lower(replace("${var.project_name}-${var.environment}-${var.cloud_provider}-${var.app_name}", "/[^a-zA-Z0-9-]/", ""))

  # ======================================================================================
  # Resource Naming with Validation (Length & Case)
  # ======================================================================================

  # Resource Group
  rg_name = substr("${local.base_name}-rg", 0, 90)

  # Storage Account (ADLS): Max 24 chars, lowercase, alphanumeric only
  st_name_raw = replace("${local.base_name}st", "-", "")
  st_name     = lower(substr(local.st_name_raw, 0, 24))

  # Synapse Workspace: Max 50 chars, lowercase, alphanumeric and hyphens
  syn_name = lower(substr("${local.base_name}-syn", 0, 50))

  # SQL Pool
  sql_pool_name = "sqlpool01"

  # Spark Pool
  spark_pool_name = "sparkpool01"

  # UAMI
  uami_name = substr("${local.base_name}-uami", 0, 128)
}
