variable "db_server" {
  type = map(object({
    name = string
    resource_group_name = string
    location = string
    version = string
  }))
}
