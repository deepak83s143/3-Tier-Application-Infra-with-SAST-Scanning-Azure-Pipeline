
variable "database_details" {
  type = map(object({
    db_name = string
    sku_name = string
    max_size_gb = number
    server_key = string
  }))
}
variable "server_id_map" {
  type = map(string
  )
}
