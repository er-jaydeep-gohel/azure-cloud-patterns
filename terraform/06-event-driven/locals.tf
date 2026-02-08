locals {
  # Base name: [project]-[env]-[cloud]-[region]-[app]
  base_name = lower(replace("${var.project_name}-${var.environment}-${var.cloud_provider}-${var.region_short}-${var.app_name}", "/[^a-zA-Z0-9-]/", ""))

  # ======================================================================================
  # Resource Naming with Validation (Length & Case)
  # ======================================================================================

  # Resource Group: Max 90 chars
  rg_name_raw = "${local.base_name}-rg"
  rg_name     = substr(local.rg_name_raw, 0, 90)

  # Storage Account: Max 24 chars, lowercase, alphanumeric only
  sa_name_raw = replace("${local.base_name}sa", "-", "")
  sa_name     = lower(substr(local.sa_name_raw, 0, 24))

  # App Service Plan (Function): Max 40 chars
  asp_name_raw = "${local.base_name}-asp"
  asp_name     = substr(local.asp_name_raw, 0, 40)

  # Function App: Max 60 chars
  func_name_raw = "${local.base_name}-func"
  func_name     = substr(local.func_name_raw, 0, 60)

  # Event Grid Topic: Max 50 chars
  eg_topic_name_raw = "${local.base_name}-eg"
  eg_topic_name     = substr(local.eg_topic_name_raw, 0, 50)

  # Service Bus Namespace: Max 50 chars
  sb_namespace_name_raw = "${local.base_name}-sb"
  sb_namespace_name     = substr(local.sb_namespace_name_raw, 0, 50)

  # Service Bus Queue: Max 50 chars
  sb_queue_name_raw = "${local.base_name}-queue"
  sb_queue_name     = substr(local.sb_queue_name_raw, 0, 50)

  # Log Analytics: Max 63 chars
  law_name_raw = "${local.base_name}-law"
  law_name     = substr(local.law_name_raw, 0, 63)

  # App Insights: Max 260 chars
  app_insights_name_raw = "${local.base_name}-ai"
  app_insights_name     = substr(local.app_insights_name_raw, 0, 260)
}
