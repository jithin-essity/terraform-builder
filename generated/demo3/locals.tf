locals {
  organization = "env-v0oti5hl1esud4iok"
  hostname     = "essity.scalr.io"
  azurerm_version = "4.20.0"
  location = "westeurope"
  owner    = ["owner@example.com"]
  location_abbreviation = "weu"
  project   = "demo3"
  environment = "dev"
  subscription_default = "00000000-0000-0000-0000-000000000000"
  subscription_dev     = "00000000-0000-0000-0000-000000000000"
  storage_module_source  = "essity.scalr.io/essity-azure/storage-account/azure"
  storage_module_version = "1.0.11"
  replication_type = "LRS"
  public_network_access_enabled = true
  network_default_action = "Allow"
  tags    = {
    project     = local.project
    environment = local.environment
    owner       = join(",", local.owner)
  }
  workspace = {
    default = {
      subId    = local.subscription_default
      env      = "default"
      location = local.location
    },
    demo3-infra-dev = {
      subId             = local.subscription_dev
      env               = local.environment
      vnet_subscription = local.subscription_dev
    }
  }
  environmentvars = contains(keys(local.workspace), terraform.workspace) ? terraform.workspace : "default"
}
