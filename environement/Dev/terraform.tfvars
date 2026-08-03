rg_v_1 = {
  rg1 = {
    rg_name     = "tim"
    rg_location = "centralindia"
  }
  rg3 = {
    rg_name     = "gim"

  rg2 = {
    rg_name     = "him"
    rg_location = "centralindia"
  }
}
# stg_v_1 = {
#   stg1 = {
#     stgv_name     = "timstg"
#     rg_name       = "tim"
#     stgv_location = "eastus"
#     stgv_act      = "Standard"
#     stgv_acc_rt   = "LRS"
#   }
# }
nsg_v_1 = {
  nsg1 = {
    nsg_name = "timnsg"
    nsg_loc  = "centralindia"
    rg_name  = "tim"
    security_rules = {
      rule_1 = {
        sr_name                    = "tt123"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }

    }

  }
}

vn_v_1 = {
  vn_001 = {
    vn_name     = "VN_demor01"
    vn_location = "centralindia"
    rg_name     = "tim"
    vn_add      = ["10.0.0.0/16"]

  }
}

sbnt_1 = {
  sbnt_001 = {
    sbn_name         = "sbnet1"
    rg_name          = "tim"
    vn_name          = "VN_demor01"
    address_prefixes = ["10.0.1.0/24"]

  }

}

nic18g92 = {
  nic18g92_1 = {
    nic_name = "nicg92001"
    location = "centralindia"
    rg_name  = "tim"
    sbn_name = "sbnet1"
    vn_name  = "VN_demor01"

    ip_configurations = {
      ip_cofig01 = {
        ip_name = "ftnicip001"

        private_ip_address_allocation = "Dynamic"
    } }


  }

}




vmb18g92001 = {
  vm0001 = {
    vm_name     = "firstvm"
    vm_location = "centralindia"
    rg_name     = "tim"
    nic_name    = "nicg92001"
    vm_size     = "Standard_B1s"

    os_disk = {

      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }

    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }

  }
}
