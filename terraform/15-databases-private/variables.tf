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
  description = "Application name (e.g., 'db-private')"
  default     = "db-private"
}

variable "admin_username" {
  description = "Admin username for VMs and DBs"
  default     = "azureuser"
}

variable "admin_password" {
  description = "Admin password for VMs and DBs"
  default     = "P@ssw0rd1234!" # In production, use a secret!
  sensitive   = true
}
