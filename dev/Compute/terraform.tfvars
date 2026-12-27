nic = {
  nic-dev = {
    name                          = "nic-dev"
    ip_configuration_name         = "internal"
    resource_group_name           = "rg-dev"
    virtual_network_name          = "vnet-dev"
    subnet_name                   = "Frontend-dev"
    private_ip_address_allocation = "Dynamic"
  }

  nic-prod = {
    name                          = "nic-prod"
    ip_configuration_name         = "internal"
    resource_group_name           = "rg-prod"
    virtual_network_name          = "vnet-prod"
    subnet_name                   = "Backend-prod"
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.1.2.6"
  }
}

vm = {
  vm-frontend-dev = {
    name           = "vm-dev"
    vm_size        = "Standard_B1s"
    admin_username = "adminuser"
    admin_password = "P@ssw0rd1234"

    image = {
      publisher = "Canonical"
      offer     = "UbuntuServer"
      sku       = "18.04-LTS"
      version   = "latest"
    }

    os_disk = {
      managed_disk_type = "Standard_LRS"
    }
  }

  vm-backend-dev = {
    name           = "vm-backend"
    vm_size        = "Standard_B2s"
    admin_username = "adminuser"
    admin_password = "P@ssw0rd5678"

    image = {
      publisher = "MicrosoftWindowsServer"
      offer     = "WindowsServer"
      sku       = "2019-Datacenter"
      version   = "latest"
    }

    os_disk = {
      managed_disk_type = "Premium_LRS"
    }
  }
}