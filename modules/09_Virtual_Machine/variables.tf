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