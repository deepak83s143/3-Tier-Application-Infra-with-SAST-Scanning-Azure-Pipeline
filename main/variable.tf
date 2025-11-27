variable "rg_details" {
  type = map(object({
    rg_name = string
    location = string
    managed_by = optional(string)
    tags = optional(map(string))
  }))
}

variable "stg_details" {
  type = map(object({
    stg_name = string
    resource_group_name = string
    location = string
    account_replication_type = string
    account_tier = string
  }))
}

variable "container_details" {
  type = map(object({
    container_name = string
    container_access_type = string
    stg_name = string
  }))
}

variable "pip_details" {
  type = map(object({
    pip_name = string
    resource_group_name = string
    location = string
    allocation_method = string
  }))
}

variable "vnet_details" {
  type = map(object({
    vnet_name = string
    resource_group_name = string
    location = string
    address_space = list(string)
    subnet = optional(list(object({
      name = string
      address_prefixes = list(string)
    })))
  }))
}

variable "db_server" {
  type = map(object({
    name = string
    resource_group_name = string
    location = string
    version = string
  }))
}

variable "database_details" {
  type = map(object({
    db_name = string
    sku_name = string
    max_size_gb = number
    server_key = string
  }))
}

variable "net_interface_create" {
  type = map(object({
    name = string
    resource_group_name = string
    location = string
    ip-config_name = string
    sub_key = string
    subnet_index = number
    has_public_ip = bool
  }))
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
