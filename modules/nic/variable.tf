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