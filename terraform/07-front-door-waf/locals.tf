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

  # Public IP: Max 80 chars
  pip_name_raw = "${local.base_name}-pip"
  pip_name     = substr(local.pip_name_raw, 0, 80)

  # Application Gateway: Max 80 chars
  agw_name_raw = "${local.base_name}-agw"
  agw_name     = substr(local.agw_name_raw, 0, 80)

  # App Service Plan: Max 40 chars
  asp_name_raw = "${local.base_name}-asp"
  asp_name     = substr(local.asp_name_raw, 0, 40)

  # Web App: Max 60 chars
  webapp_name_raw = "${local.base_name}-web"
  webapp_name     = substr(local.webapp_name_raw, 0, 60)

  # Front Door Profile: Max 64 chars
  fd_profile_name_raw = "${local.base_name}-fd"
  fd_profile_name     = substr(local.fd_profile_name_raw, 0, 64)

  # Log Analytics: Max 63 chars
  law_name_raw = "${local.base_name}-law"
  law_name     = substr(local.law_name_raw, 0, 63)

  # App Insights: Max 260 chars
  app_insights_name_raw = "${local.base_name}-ai"
  app_insights_name     = substr(local.app_insights_name_raw, 0, 260)
}
