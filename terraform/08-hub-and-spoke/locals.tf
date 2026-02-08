locals {
  # Base name: [project]-[env]-[cloud]-[region]-[app]
  base_name = lower(replace("${var.project_name}-${var.environment}-${var.cloud_provider}-${var.region_short}-${var.app_name}", "/[^a-zA-Z0-9-]/", ""))

  # ======================================================================================
  # Resource Naming with Validation (Length & Case)
  # ======================================================================================

  # Resource Group: Max 90 chars
  rg_name_raw = "${local.base_name}-rg"
  rg_name     = substr(local.rg_name_raw, 0, 90)

  # Hub VNet: Max 64 chars
  hub_vnet_name_raw = "${local.base_name}-hub-vnet"
  hub_vnet_name     = substr(local.hub_vnet_name_raw, 0, 64)

  # Spoke VNet: Max 64 chars
  spoke_vnet_name_raw = "${local.base_name}-spoke-vnet"
  spoke_vnet_name     = substr(local.spoke_vnet_name_raw, 0, 64)

  # Bastion Public IP: Max 80 chars
  bastion_pip_name_raw = "${local.base_name}-bastion-pip"
  bastion_pip_name     = substr(local.bastion_pip_name_raw, 0, 80)

  # Bastion Host: Max 80 chars
  bastion_name_raw = "${local.base_name}-bastion"
  bastion_name     = substr(local.bastion_name_raw, 0, 80)

  # VM Network Interface: Max 80 chars
  nic_name_raw = "${local.base_name}-vm-nic"
  nic_name     = substr(local.nic_name_raw, 0, 80)

  # Virtual Machine: Max 64 chars
  vm_name_raw = "${local.base_name}-vm"
  vm_name     = substr(local.vm_name_raw, 0, 64)
}
