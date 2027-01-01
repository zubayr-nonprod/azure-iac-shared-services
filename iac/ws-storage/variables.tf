# variables.tf
# Input variables for the root module.

variable "environment" {
  description = "Deployment environment (e.g. staging, production)."
  type        = string
}

variable "name_prefix" {
  description = "Prefix used for resource names (letters, digits and hyphens; keep it short)."
  type        = string
  default     = "ss"
}

variable "postgresql_version" {
  description = "PostgreSQL major version."
  type        = string
  default     = "16"
}

variable "postgresql_sku" {
  description = "PostgreSQL Flexible Server SKU."
  type        = string
  default     = "B_Standard_B2ms"
}

variable "postgresql_storage_mb" {
  description = "PostgreSQL storage capacity in MB."
  type        = number
  default     = 32768
}

variable "backup_retention_days" {
  description = "Number of days to retain database backups."
  type        = number
  default     = 7
}