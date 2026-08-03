variable "rg_v_1" {
  type = map(object({
    rg_name     = string
    rg_location = string
    rg_mgby     = optional(string)
    rg_tags     = optional(map(string))

  }))
}

# variable "stg_v_1" {
#   type = map(object({
#     stgv_name     = string
#     rg_name       = string
#     stgv_location = string
#     stgv_act      = string
#     stgv_acc_rt   = string
#     stgv_tag      = optional(map(string))

#   }))
# }

variable "nsg_v_1" {
  type = map(object({
    nsg_name = string
    nsg_loc  = string
    rg_name  = string
    security_rules = optional(map(object({
      sr_name                    = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    })))

    }
  ))
}

variable "vn_v_1" {
  type = map(object({
    vn_name     = string
    vn_location = string
    rg_name     = string
    vn_add      = optional(list(string))
    vn_dns      = optional(list(string))
  }))

}
variable "sbnt_1" {
  type = map(object({
    sbn_name         = string
    rg_name          = string
    vn_name          = string
    address_prefixes = optional(list(string))
    # del_name= optional(string)
    # sd_name= optional(string)
    # sd_action=optional(list(string))

  }))
}


variable "nic18g92" {
  type = map(object({
    nic_name = string
    location = string
    rg_name  = string
    sbn_name = string
    vn_name  = string

    ip_configurations = map(object({
      ip_name                       = string
      private_ip_address_allocation = string
    }))


  }))

}


variable "vmb18g92001" {
  type = map(object({
    vm_name     = string
    vm_location = string
    rg_name     = string
    nic_name    = string
    vm_size     = string

    source_image_reference = map(string)

    os_disk = map(string)


  }))

}

