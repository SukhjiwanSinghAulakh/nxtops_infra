resource "azurerm_public_ip" "pip" {
  for_each            = var.public_ip
  name                = each.value.name
  location            = data.azurerm_resource_group.rg[each.key].location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name

  allocation_method   = each.value.allocation_method
  
  }