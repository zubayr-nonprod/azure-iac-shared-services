# terraform.tf
# Terraform settings, backend, and required providers.

terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.61.0"
    }

    azapi = {
      source  = "Azure/azapi"
      version = "~> 2.0"
    }
  }

  # Values are supplied at 'terraform init' by the shared tf-azure-template pipeline.
  backend "azurerm" {}
}
