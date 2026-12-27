data "azurerm_resource_group" "rg" {
  for_each = var.subnet_nsg_association

  name = each.value.resource_group_name
}

data "azurerm_virtual_network" "vnet" {
  for_each = var.subnet_nsg_association

  name                = each.value.virtual_network_name
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
}
data "azurerm_subnet" "subnet" {
  for_each = var.subnet_nsg_association

  name                 = each.value.subnet_name
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  virtual_network_name = data.azurerm_virtual_network.vnet[each.key].name
}

data "azurerm_network_security_group" "nsg" {
  for_each = var.subnet_nsg_association

  name                = each.value.nsg_name
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
}
