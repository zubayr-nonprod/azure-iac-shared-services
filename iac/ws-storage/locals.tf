# locals.tf
# Local values used across the root module.

locals {
  environment = "prod"
  location    = "swedencentral"

  database_resource_group = "rg-${var.name_prefix}-storage-${local.environment}"
  compute_resource_group  = "rg-${var.name_prefix}-compute-${local.environment}"

  aks_name = "aks-${var.name_prefix}-${local.environment}"

  postgres_server_name = "psql-${var.name_prefix}-backstage-${local.environment}"

  postgres_admin = {
    object_id = "b3ee60d8-b427-40af-858b-1048117b2502"
    username  = "zubayr-dev@zubayrtoyer3gmail.onmicrosoft.com"
  }

  backstage_identity_name = "id-ss-backstage-${local.environment}"

  kubernetes_namespace       = "backstage"
  kubernetes_service_account = "backstage"

  common_tags = {
    Project     = "shared-services"
    Environment = local.environment
    Workload    = "backstage"
    ManagedBy   = "terraform"
  }
}