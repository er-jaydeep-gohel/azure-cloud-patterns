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
  description = "Application name (e.g., 'analytics')"
  default     = "analytics"
}

variable "sql_admin_login" {
  description = "SQL Administrator Login"
  default     = "sqladminuser"
}

variable "sql_admin_password" {
  description = "SQL Administrator Password"
  default     = "P@ssw0rd1234!" # In production, use a secret!
  sensitive   = true
}
