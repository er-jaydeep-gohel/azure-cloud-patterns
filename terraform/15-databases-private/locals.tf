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

  # UAMI
  uami_name = substr("${local.base_name}-uami", 0, 128)

  # SQL Server: Max 63 chars, lowercase, alphanumeric and hyphens
  sql_name = lower(substr("${local.base_name}-sql", 0, 63))

  # MySQL Flexible Server: Max 63 chars, lowercase, alphanumeric and hyphens
  mysql_name = lower(substr("${local.base_name}-mysql", 0, 63))

  # PostgreSQL Flexible Server: Max 63 chars, lowercase, alphanumeric and hyphens
  postgres_name = lower(substr("${local.base_name}-psql", 0, 63))

  # Jumpbox VM
  vm_name = substr("${local.base_name}-vm", 0, 64)
}
