locals {
  # Naming convention for Management Groups
  # Pattern: [root_id]-[scope]

  platform_id      = lower(replace("${var.root_id}-platform", "/[^a-zA-Z0-9-]/", ""))
  landing_zones_id = lower(replace("${var.root_id}-landingzones", "/[^a-zA-Z0-9-]/", ""))
  sandbox_id       = lower(replace("${var.root_id}-sandbox", "/[^a-zA-Z0-9-]/", ""))
}
