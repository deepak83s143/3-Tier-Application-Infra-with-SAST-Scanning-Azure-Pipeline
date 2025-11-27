variable "container_details" {
  type = map(object({
    container_name = string
    stg_name = string
    container_access_type = string
  }))
}
variable "storage_accounts" {}

