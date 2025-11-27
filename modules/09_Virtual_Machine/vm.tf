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

resource "azurerm_linux_virtual_machine" "vm_create" {
  for_each = var.vm_details
  name = each.value.vm_name
  resource_group_name = "deepak"
  location = "centralindia"
  network_interface_ids = [var.interface_key[each.value.interface_key]]
  size = each.value.size
  admin_username = data.azurerm_key_vault_secret.vm_uname.value
  admin_password = data.azurerm_key_vault_secret.vm_pass.value
  disable_password_authentication = each.value.disable_password_authentication
  os_disk {
    storage_account_type = each.value.storage_account_type
    caching = each.value.caching
  }
  source_image_reference {
    publisher = each.value.publisher
    offer = each.value.offer
    sku = each.value.sku
    version = each.value.version
  }
}


variable "vm_details" {
  type = map(object({
    vm_name = string
    size = string
    disable_password_authentication = bool
    storage_account_type = string
    caching = string
    publisher = string
    offer = string
    sku = string
    version = string
    interface_key  = string
    interface_index = number
  }))
}

variable "interface_key" {
  type = map(string)
}