resource "azurerm_linux_virtual_machine" "vm001" {
  for_each                        = var.vmb18g92001
  name                            = each.value.vm_name
  location                        = each.value.vm_location
  resource_group_name             = each.value.rg_name
  network_interface_ids           = [data.azurerm_network_interface.nicb1[each.key].id]
  size                            = each.value.vm_size
  admin_username                  = "dheeraj"
  admin_password                  = "Dhiraj@280382"
  disable_password_authentication = false

  os_disk {

    caching              = each.value.os_disk.caching
    storage_account_type = each.value.os_disk.storage_account_type

  }

  source_image_reference {

    publisher = each.value.source_image_reference.publisher
    offer     = each.value.source_image_reference.offer
    sku       = each.value.source_image_reference.sku
    version   = each.value.source_image_reference.version

  }
}
