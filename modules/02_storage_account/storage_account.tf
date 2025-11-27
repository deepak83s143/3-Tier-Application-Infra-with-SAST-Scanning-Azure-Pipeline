resource "azurerm_storage_account" "stg_create" {
  for_each = var.stg_details
  name = each.value.stg_name
  resource_group_name = each.value.resource_group_name
  location = each.value.location
  account_replication_type = each.value.account_replication_type
  account_tier = each.value.account_tier
}

output "storage_accounts" {
  value = {
    for s, k in azurerm_storage_account.stg_create :
    s => {
      id = k.id
      name = k.name
      resource_group_name = k.resource_group_name
    }
  }
}