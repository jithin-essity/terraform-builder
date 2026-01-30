module "storage_account" {
  source  = local.storage_module_source
  version = local.storage_module_version ### This will change when a new version is released ###

  resource_group_name           = azurerm_resource_group.data.name
  location                      = local.location
  environment                   = local.environment
  project                       = local.project
  replication_type              = local.replication_type
  public_network_access_enabled = local.public_network_access_enabled

  network_rules = {
    default_action = local.network_default_action
    bypass         = ["AzureServices"]
    ip_rules       = []
    subnet_ids     = []
  }
}
