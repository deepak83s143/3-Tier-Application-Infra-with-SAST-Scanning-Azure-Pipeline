variable "stg_details" {
  type = map(object({
    stg_name = string
    resource_group_name = string
    location = string
    account_replication_type = string
    account_tier = string
  }))
}