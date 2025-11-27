rg_details = {
    rg1 = {
        rg_name = "deepak"
        location = "centralindia"
    }
    rg2 = {
        rg_name = "manya"
        location = "centralindia"
        managed_by = "minakshi"
        tags = {
            "relation" : "mother"
        }
    }
}

stg_details = {
    stg1 = {
        stg_name = "deepakstgmdm"
        resource_group_name = "deepak"
        location = "centralindia"
        account_replication_type = "LRS"
        account_tier = "Standard"
    }
    stg2 = {
        stg_name = "minakshistgmdm"
        resource_group_name = "manya"
        location = "centralindia"
        account_replication_type = "LRS"
        account_tier = "Standard"
    }
}

container_details = {
  "container1" = {
        container_name        = "madmbackup1"
        container_access_type = "blob"
        stg_name    =    "deepakstgmdm"
  }
  "container2" = {
        container_name        = "mdmbackup2"
        container_access_type = "blob"
        stg_name    =    "minakshistgmdm"
  }
}

pip_details = {
    "pip1" = {
    pip_name = "mdm-pip1"
    resource_group_name = "deepak"
    location = "centralindia"
    allocation_method = "Static"
  }
}

vnet_details = {
    "vnet1" = {
        vnet_name = "mdm_vnet1"
        resource_group_name = "deepak"
        location = "centralindia"
        address_space = ["192.168.0.0/16"]
        subnet = [ {
            name = "mdm_frontend_sub"
            address_prefixes = ["192.168.1.0/24"]
        },
        {
            name = "mdm_backend_sub"
            address_prefixes = ["192.168.2.0/24"]
        },
        {
            name = "mdm_database_sub"
            address_prefixes = ["192.168.3.0/24"]
        }]
    }

}

db_server = {
  "db-server1" = {
        name = "mdm-dbserver-1"
        resource_group_name = "deepak"
        location = "centralindia"
        version = "12.0"
    }

}

database_details = {
    "db1" = {
        db_name = "mdm_db-1"
        sku_name = "S0"
        max_size_gb = 20
        server_key = "db-server1"
    }
}

net_interface_create = {
    "net_interface1" = {
        name = "mdm-frontend"
        resource_group_name = "deepak"
        location = "centralindia"
        ip-config_name = "mdm-frontend-ip"
        sub_key = "vnet1"
        subnet_index = 0
        has_public_ip = true
    }
    "net_interface2" = {
        name = "mdm-backend"
        resource_group_name = "deepak"
        location = "centralindia"
        ip-config_name = "mdm-backend-ip"
        sub_key = "vnet1"
        subnet_index = 2
        has_public_ip = false
    }
}

vm_details = {
  "vm1" = {
    vm_name = "frontend-vm"
    size = "Standard_D2a_v4"
    disable_password_authentication = false
    storage_account_type = "Standard_LRS"
    caching = "ReadWrite"
    publisher = "canonical"
    offer = "0001-com-ubuntu-server-jammy"
    sku = "22_04-lts"
    version = "latest"
    interface_key = "net_interface1"
    interface_index = 0
  }
"vm2" = {
    vm_name = "backend-vm"
    size = "Standard_D2a_v4"
    disable_password_authentication = false
    storage_account_type = "Standard_LRS"
    caching = "ReadWrite"
    publisher = "canonical"
    offer = "0001-com-ubuntu-server-jammy"
    sku = "22_04-lts"
    version = "latest"
    interface_key = "net_interface2"
    interface_index = 0
  }
}