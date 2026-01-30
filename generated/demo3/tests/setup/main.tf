terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = local.azurerm_version
    }
  }
}

provider "azurerm" {
  features {}
}
