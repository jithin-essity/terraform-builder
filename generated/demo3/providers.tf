terraform {
  cloud {
    organization = local.organization ## Project: local.project ##
    hostname     = local.hostname
    workspaces {
      tags = [local.project, "infra"] ## Project: local.project ##
    }
  }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = local.azurerm_version ## This will change when a new version is released ##
    }
  }
}

provider "azurerm" {
  storage_use_azuread = true
  # Configuration options
  use_cli = true
  features {}
}
