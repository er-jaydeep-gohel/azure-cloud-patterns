locals {
  # Base name: [project]-[env]-[cloud]-[app]
  base_name = lower(replace("${var.project_name}-${var.environment}-${var.cloud_provider}-${var.app_name}", "/[^a-zA-Z0-9-]/", ""))

  # ======================================================================================
  # Resource Naming with Validation (Length & Case)
  # ======================================================================================

  # Resource Group
  rg_name = substr("${local.base_name}-rg", 0, 90)

  # VNet
  vnet_name = substr("${local.base_name}-vnet", 0, 64)

  # Storage Account: Max 24 chars, lowercase, alphanumeric only
  st_name_raw = replace("${local.base_name}st", "-", "")
  st_name     = lower(substr(local.st_name_raw, 0, 24))

  # Key Vault: Max 24 chars, alphanumeric and hyphens
  kv_name = substr("${local.base_name}-kv", 0, 24)

  # Application Insights
  ai_name = substr("${local.base_name}-ai", 0, 255)

  # Container Registry (ACR): Max 50 chars, alphanumeric only
  acr_name_raw = replace("${local.base_name}acr", "-", "")
  acr_name     = lower(substr(local.acr_name_raw, 0, 50))

  # AML Workspace
  aml_name = substr("${local.base_name}-aml", 0, 33)

  # AML Compute Cluster
  aml_compute_name = "cpu-cluster"

  # UAMI
  uami_name = substr("${local.base_name}-uami", 0, 128)
}
