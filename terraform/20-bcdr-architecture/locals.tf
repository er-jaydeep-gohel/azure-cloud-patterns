locals {
  # Base name: [project]-[env]-[cloud]-[app]
  base_name = lower(replace("${var.project_name}-${var.environment}-${var.cloud_provider}-${var.app_name}", "/[^a-zA-Z0-9-]/", ""))

  # ======================================================================================
  # Resource Naming with Validation (Length & Case)
  # ======================================================================================

  # Resource Group
  rg_name = substr("${local.base_name}-rg", 0, 90)

  # Recovery Services Vault
  rsv_name = substr("${local.base_name}-rsv", 0, 50)

  # Storage Account (for replication/diagnostics): Max 24 chars, lowercase, alphanumeric only
  st_name_raw = replace("${local.base_name}st", "-", "")
  st_name     = lower(substr(local.st_name_raw, 0, 24))

  # UAMI
  uami_name = substr("${local.base_name}-uami", 0, 128)
}
