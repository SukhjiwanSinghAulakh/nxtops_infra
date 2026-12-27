nsg = {
  "nsg-dev" = {
    name                = "nsg-dev"
    resource_group_name = "rg-dev"
    security_rule = {
      name                       = "rule1"
      priority                   = 1000
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges    = ["80", "443"]
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }

  "nsg-prod" = {
    name                = "nsg-prod"
    resource_group_name = "rg-prod"
    security_rule = {
      name                       = "rule3"
      priority                   = 1002
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges    = ["80", "443"]
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
}

subnet_nsg_association = {
  "subnet-nsg-association-dev" = {
    resource_group_name   = "rg-dev"
    virtual_network_name  = "vnet-dev"
    subnet_name           = "Frontend-dev"
    nsg_name              = "nsg-dev"
  }

  "subnet-nsg-association-prod" = {
    resource_group_name   = "rg-prod"
    virtual_network_name  = "vnet-prod"
    subnet_name           = "Frontend-prod"
    nsg_name              = "nsg-prod"
  } 
}