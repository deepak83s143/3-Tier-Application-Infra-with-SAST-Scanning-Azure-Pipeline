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


