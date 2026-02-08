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
  description = "Primary Azure region (Active)"
  default     = "eastus"
}

variable "region_secondary" {
  description = "Secondary Azure region (Passive/DR)"
  default     = "westus"
}

variable "app_name" {
  description = "Application name (e.g., 'dr-app')"
  default     = "dr-app"
}
