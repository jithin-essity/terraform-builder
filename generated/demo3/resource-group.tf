resource "azurerm_resource_group" "data" {
  name     = "rg-data-${local.environment}-${local.location_abbreviation}"
  location = local.location
  tags     = local.tags
}
