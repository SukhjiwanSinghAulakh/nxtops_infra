vnet = {
  dev = {
    name                = "vnet-dev"
    address_space       = ["10.0.0.0/16"]
    resource_group_name = "rg-dev"
  }

  prod = {
    name                = "vnet-prod"
    address_space       = ["10.1.0.0/16"]
    resource_group_name = "rg-prod"
  }
}

subnet = {
  dev_frontend = {
    name                 = "Frontend-dev"
    virtual_network_name = "vnet-dev"
    address_prefixes     = ["10.0.1.0/24"]
    resource_group_name  = "rg-dev"
  }
  dev_backend = {
    name                 = "Backend-dev"
    virtual_network_name = "vnet-dev"
    address_prefixes     = ["10.0.2.0/24"]
    resource_group_name  = "rg-dev"
  }
  dev_database = {
    name                 = "Database-dev"
    virtual_network_name = "vnet-dev"
    address_prefixes     = ["10.0.3.0/24"]
    resource_group_name  = "rg-dev"
  }

  prod_frontend = {
    name                 = "Frontend-prod"
    virtual_network_name = "vnet-prod"
    address_prefixes     = ["10.1.1.0/24"]
    resource_group_name  = "rg-prod"
  }
  prod_backend = {
    name                 = "Backend-prod"
    virtual_network_name = "vnet-prod"
    address_prefixes     = ["10.1.2.0/24"]
    resource_group_name  = "rg-prod"
  }
  prod_database = {
    name                 = "Database-prod"
    virtual_network_name = "vnet-prod"
    address_prefixes     = ["10.1.3.0/24"]
    resource_group_name  = "rg-prod"
  }
}

public_ip = {
  dev_pip = {
    name                = "pip-dev"
    resource_group_name = "rg-dev"
    allocation_method   = "Static"
  }
  prod_pip = {
    name                = "pip-prod"
    resource_group_name = "rg-prod"
    allocation_method   = "Static"
  }
}