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
variable "sub_id" {
    type = map(list(string))
  }