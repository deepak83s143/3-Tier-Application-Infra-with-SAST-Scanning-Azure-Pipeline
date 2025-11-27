
data "azurerm_public_ip" "pip_details" {
  name = "mdm-pip1"
  resource_group_name = "deepak"
}
resource "azurerm_network_interface" "net_interface" {
  for_each = var.net_interface_create
  name = each.value.name
  resource_group_name = each.value.resource_group_name
  location = each.value.location
  ip_configuration {
    name = each.value.ip-config_name
    subnet_id = var.sub_id[each.value.sub_key][each.value.subnet_index]
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = each.value.has_public_ip ? data.azurerm_public_ip.pip_details.id : null
    }
}

output "network_interface_ids" {
  value = { for k, v in azurerm_network_interface.net_interface : k => v.id }
}