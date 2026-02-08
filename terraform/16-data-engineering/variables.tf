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
  description = "Azure region"
  default     = "eastus"
}

variable "app_name" {
  description = "Application name (e.g., 'data')"
  default     = "data"
}
