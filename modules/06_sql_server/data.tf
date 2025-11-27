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