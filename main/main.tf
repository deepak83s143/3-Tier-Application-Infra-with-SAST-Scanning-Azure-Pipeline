module "rg_create" {
  source = "../modules/01_resource_group"
  rg_details = var.rg_details
}

module "stg_create" {
  depends_on = [ module.rg_create ]
  source = "../modules/02_storage_account"
  stg_details = var.stg_details
}

module "container_create" {
  depends_on = [ module.stg_create ]
  source = "../modules/03_storage_container"
  container_details = var.container_details
  storage_accounts = module.stg_create.storage_accounts
}

module "pip_name" {
  depends_on = [ module.container_create ]
  source = "../modules/04-Public_IP"
  pip_details = var.pip_details
}

module "vnet_create" {
  depends_on = [ module.pip_name ]
  source = "../modules/05_Virtual_Net"
  vnet_details = var.vnet_details
}

module "db_server_create" {
  depends_on = [ module.vnet_create ]
  source = "../modules/06_sql_server"
  db_server = var.db_server
}

module "db_create" {
  depends_on = [ module.db_server_create ]
  source = "../modules/07_sql_database"
  database_details = var.database_details
  server_id_map = module.db_server_create.db_server_ids
}

module "net_interface_create" {
  depends_on = [ module.db_create ]
  source = "../modules/08_net_interface"
  net_interface_create = var.net_interface_create
  sub_id = module.vnet_create.snet_ids
}

module "vm_creation" {
  depends_on = [ module.net_interface_create ]
  source = "../modules/09_Virtual_Machine"
  vm_details = var.vm_details
  interface_key = module.net_interface_create.network_interface_ids
}


output "storage_accounts" {
  value = module.stg_create.storage_accounts
}

output "snet-id" {
  value = module.vnet_create.snet_ids
}

output "net-network_interface_ids" {
  value = module.net_interface_create.network_interface_ids
}