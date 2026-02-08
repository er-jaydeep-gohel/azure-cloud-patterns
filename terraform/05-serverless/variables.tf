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

variable "region_short" {
  description = "Short region code (e.g., 'eus')"
  default     = "eus"
}

variable "location" {
  description = "Azure region (e.g., 'eastus')"
  default     = "eastus"
}

variable "app_name" {
  description = "Application name (e.g., 'serverless')"
  default     = "serverless"
}
