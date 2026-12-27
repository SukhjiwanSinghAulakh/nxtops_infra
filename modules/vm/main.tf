resource "azurerm_virtual_machine" "vm" {
    for_each = var.vm
    name                  = each.value.name
    location              = data.azurerm_resource_group.rg[each.key].location
    resource_group_name   = data.azurerm_resource_group.rg[each.key].name
    network_interface_ids = [data.azurerm_network_interface.nic[each.key].id]
    vm_size              = each.value.vm_size
    storage_image_reference {
        publisher = each.value.image.publisher
        offer     = each.value.image.offer
        sku       = each.value.image.sku
        version   = each.value.image.version
    }
    storage_os_disk {
        name              = "${each.value.name}-osdisk"
        caching           = "ReadWrite"
        create_option     = "FromImage"
        managed_disk_type = each.value.os_disk.managed_disk_type
    }
    os_profile {
        computer_name  = each.value.name
        admin_username = each.value.admin_username
        admin_password = each.value.admin_password
    }
    os_profile_linux_config {
        disable_password_authentication = false
    }
    
  
}