data "azurerm_client_config" "this" {}

data "azurerm_resource_group" "this" {
  name = "rg-default-${local.environment}"
}
