resource "azurerm_resource_group" "rg_code" {
  for_each = var.rg_details
  name = each.value.rg_name
  location = each.value.location
  managed_by = lookup(each.value, "managed_by" , null)
  tags = lookup(each.value, "tags" , null)
}