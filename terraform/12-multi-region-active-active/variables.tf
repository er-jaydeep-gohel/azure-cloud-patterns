variable "project_name" {
  description = "Project name (e.g., 'demo')"
  default     = "demo"
}

variable "environment" {
  description = "Environment (e.g., 'dev', 'prod')"
  default     = "dev"
}

variable "cloud_provider" {
  description = "Cloud provider (e.g., 'az')"
  default     = "az"
}

variable "region_primary" {
  description = "Primary Azure region (e.g., 'eastus')"
  default     = "eastus"
}

variable "region_secondary" {
  description = "Secondary Azure region (e.g., 'westus')"
  default     = "westus"
}

variable "app_name" {
  description = "Application name (e.g., 'multiregion')"
  default     = "multiregion"
}
