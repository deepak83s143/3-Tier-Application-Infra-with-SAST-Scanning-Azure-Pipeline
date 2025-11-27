locals {
  valid_containers = {
    for key, val in var.container_details : key => val if length([ for sa in var.storage_accounts : sa if lower(sa.name) == lower(val.stg_name)]) > 0 }
  }


resource "azurerm_storage_container" "container_create" {
  for_each = var.container_details
  name = each.value.container_name
  storage_account_id = [ for sa in var.storage_accounts : sa if lower(sa.name) == lower(each.value.stg_name)][0].id
  container_access_type = each.value.container_access_type

}

