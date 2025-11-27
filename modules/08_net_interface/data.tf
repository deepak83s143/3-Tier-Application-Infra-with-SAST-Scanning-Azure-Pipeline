
data "azurerm_public_ip" "pip_details" {
  name = "mdm-pip1"
  resource_group_name = "deepak"
}