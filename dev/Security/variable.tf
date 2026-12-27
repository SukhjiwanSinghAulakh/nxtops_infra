variable "nsg" {
  description = "The name of the Network Security Group."
  type = map(object({
    name                = string
    resource_group_name = string
    security_rule = object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_ranges    = list(string)
      source_address_prefix      = string
      destination_address_prefix = string
    })
  }))
}

variable "subnet_nsg_association" {
}