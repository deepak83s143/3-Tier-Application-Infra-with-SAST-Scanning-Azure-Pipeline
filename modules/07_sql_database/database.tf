resource "azurerm_mssql_database" "sql_database" {
  for_each = var.database_details
  name = each.value.db_name
  server_id = var.server_id_map[each.value.server_key]
  sku_name = each.value.sku_name
  max_size_gb = each.value.max_size_gb
  license_type   = "LicenseIncluded"
  collation      = "SQL_Latin1_General_CP1_CI_AS"
  zone_redundant = false

}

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

output "db_ids" {
  value = { for k, s in azurerm_mssql_database.sql_database : k => s.id}
}