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
  description = "Application name (e.g., 'hubspoke')"
  default     = "hubspoke"
}

variable "admin_username" {
  description = "Admin username for the VM"
  default     = "azureuser"
}

variable "admin_password" {
  description = "Admin password for the VM (Use SSH keys in production!)"
  default     = "P@ssw0rd1234!"
  sensitive   = true
}
