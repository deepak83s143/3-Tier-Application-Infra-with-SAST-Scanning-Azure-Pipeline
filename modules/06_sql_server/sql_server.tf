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


output "db_server_ids" {
  value = { for k, v in azurerm_mssql_server.db_server_create : k => v.id}
}