data "azurerm_key_vault" "mademi-kv" {
  name = "mademi-kv"
  resource_group_name = "mademi-rg"
}
data "azurerm_key_vault_secret" "adminuname" {
  name = "db-admin-uname"
  key_vault_id = data.azurerm_key_vault.mademi-kv.id
}
data "azurerm_key_vault_secret" "adminpass" {
  name = "db-admin-pass"
  key_vault_id = data.azurerm_key_vault.mademi-kv.id
}

resource "azurerm_mssql_server" "db_server_create" {
  for_each = var.db_server
  name = each.value.name
  resource_group_name = each.value.resource_group_name
  location = each.value.location
  version = each.value.version
  administrator_login = data.azurerm_key_vault_secret.adminuname.value
  administrator_login_password = data.azurerm_key_vault_secret.adminpass.value
  minimum_tls_version = "1.2"
   
}

variable "db_server" {
  type = map(object({
    name = string
    resource_group_name = string
    location = string
    version = string
  }))
}

output "db_server_ids" {
  value = { for k, v in azurerm_mssql_server.db_server_create : k => v.id}
}