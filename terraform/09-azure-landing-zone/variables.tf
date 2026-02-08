variable "root_id" {
  description = "Root Management Group ID (e.g., 'myorg')"
  default     = "myorg"
}

variable "root_name" {
  description = "Root Management Group Display Name"
  default     = "My Organization"
}

variable "allowed_locations" {
  description = "List of allowed Azure regions"
  type        = list(string)
  default     = ["eastus", "westus"]
}
