variable "vm" {
  type = map(object({
    name          = string
    vm_size       = string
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