locals {
  # Base name: [project]-[env]-[cloud]-[region]-[app]
  base_name = lower(replace("${var.project_name}-${var.environment}-${var.cloud_provider}-${var.region_short}-${var.app_name}", "/[^a-zA-Z0-9-]/", ""))

  # ======================================================================================
  # Resource Naming with Validation (Length & Case)
  # ======================================================================================

  # Resource Group: Max 90 chars
  rg_name_raw = "${local.base_name}-rg"
  rg_name     = substr(local.rg_name_raw, 0, 90)

  # VNet: Max 64 chars
  vnet_name_raw = "${local.base_name}-vnet"
  vnet_name     = substr(local.vnet_name_raw, 0, 64)

  # Subnet: Max 80 chars
  subnet_name_raw = "${local.base_name}-subnet"
  subnet_name     = substr(local.subnet_name_raw, 0, 80)

  # Key Vault: Max 24 chars, alphanumeric and dashes
  kv_name_raw = "${local.base_name}-kv"
  kv_name     = substr(local.kv_name_raw, 0, 24)

  # Storage Account: Max 24 chars, lowercase, alphanumeric only
  sa_name_raw = replace("${local.base_name}sa", "-", "")
  sa_name     = lower(substr(local.sa_name_raw, 0, 24))

  # User Assigned Managed Identity: Max 128 chars
  uami_name_raw = "${local.base_name}-uami"
  uami_name     = substr(local.uami_name_raw, 0, 128)
}
