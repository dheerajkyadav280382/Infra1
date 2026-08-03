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
