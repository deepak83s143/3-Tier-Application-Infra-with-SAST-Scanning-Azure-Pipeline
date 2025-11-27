data "azurerm_key_vault" "mademi-kv" {
    name = "mademi-kv"
    resource_group_name = "mademi-rg"
}

data "azurerm_key_vault_secret" "vm_uname" {
  name = "user-name"
  key_vault_id = data.azurerm_key_vault.mademi-kv.id
}

data "azurerm_key_vault_secret" "vm_pass" {
  name = "user-pass"
  key_vault_id = data.azurerm_key_vault.mademi-kv.id
}