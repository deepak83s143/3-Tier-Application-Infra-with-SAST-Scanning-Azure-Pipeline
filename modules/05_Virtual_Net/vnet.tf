resource "azurerm_virtual_network" "vnet_create" {
  for_each = var.vnet_details
  name = each.value.vnet_name
  resource_group_name = each.value.resource_group_name
  location = each.value.location
  address_space = each.value.address_space

  dynamic "subnet" {
    for_each = lookup(each.value,"subnet", [])
    content {
       name = subnet.value.name
       address_prefixes = subnet.value.address_prefixes  
    }
  }
}

output "snet_ids" {
  value = {
    for snetid, snet in azurerm_virtual_network.vnet_create : snetid => [for s in snet.subnet : s.id] 
  }
}