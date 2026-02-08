locals {
  # Base name: [project]-[env]-[cloud]-[region]-[app]
  base_name = lower(replace("${var.project_name}-${var.environment}-${var.cloud_provider}-${var.region_short}-${var.app_name}", "/[^a-zA-Z0-9-]/", ""))

  # ======================================================================================
  # Resource Naming with Validation (Length & Case)
  # ======================================================================================

  # Resource Group: Max 90 chars
  rg_name_raw = "${local.base_name}-rg"
  rg_name     = substr(local.rg_name_raw, 0, 90)

  # ACR: Max 50 chars, alphanumeric only
  acr_name_raw = replace("${local.base_name}acr", "-", "")
  acr_name     = lower(substr(local.acr_name_raw, 0, 50))

  # AKS Cluster: Max 63 chars, alphanumeric, hyphens, underscore
  aks_name_raw = "${local.base_name}-cluster"
  aks_name     = substr(local.aks_name_raw, 0, 63)

  # User Assigned Identity: Max 128 chars
  uami_name_raw = "${local.base_name}-uami"
  uami_name     = substr(local.uami_name_raw, 0, 128)

  # Log Analytics: Max 63 chars
  law_name_raw = "${local.base_name}-law"
  law_name     = substr(local.law_name_raw, 0, 63)
}
