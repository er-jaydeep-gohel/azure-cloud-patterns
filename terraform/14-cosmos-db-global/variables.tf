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

variable "location" {
  description = "Primary Azure region (Write Region)"
  default     = "eastus"
}

variable "failover_location" {
  description = "Secondary Azure region (Read Region)"
  default     = "westus"
}

variable "app_name" {
  description = "Application name (e.g., 'cosmos')"
  default     = "cosmos"
}
