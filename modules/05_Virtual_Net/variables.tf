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