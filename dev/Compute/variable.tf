variable "nic" {
  type = map(object({
    name                          = string
    resource_group_name           = string
    virtual_network_name          = string
    subnet_name                   = string
    ip_configuration_name         = string
    private_ip_address_allocation = string
    private_ip_address            = optional(string)
    public_ip_address_id          = optional(string)
  }))
}
variable "vm" {
  type = map(object({
    name           = string
    vm_size        = string
    admin_username = string
    admin_password = string

    image = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })

    os_disk = object({
      managed_disk_type = string
    })
  }))

  sensitive = true
}