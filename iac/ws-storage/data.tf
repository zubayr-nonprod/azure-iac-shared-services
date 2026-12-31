# data.tf
# Data sources referenced by the root module.

data "azurerm_client_config" "current" {}

data "azurerm_resource_group" "database" {
  name = local.database_resource_group
}

data "azurerm_resource_group" "compute" {
  name = local.compute_resource_group
}

data "azapi_resource" "aks" {
  type      = "Microsoft.ContainerService/managedClusters@2025-05-01"
  name      = local.aks_name
  parent_id = data.azurerm_resource_group.compute.id

  response_export_values = [
    "properties.networkProfile.loadBalancerProfile.effectiveOutboundIPs",
    "properties.oidcIssuerProfile.issuerURL"
  ]
}

locals {
  aks_outbound_ip_ids = toset([
    for ip in data.azapi_resource.aks.output.properties.networkProfile.loadBalancerProfile.effectiveOutboundIPs :
    ip.id
  ])

  aks_oidc_issuer = data.azapi_resource.aks.output.properties.oidcIssuerProfile.issuerURL
}

data "azapi_resource" "aks_outbound_ip" {
  for_each = local.aks_outbound_ip_ids

  type        = "Microsoft.Network/publicIPAddresses@2024-05-01"
  resource_id = each.value

  response_export_values = [
    "properties.ipAddress"
  ]
}