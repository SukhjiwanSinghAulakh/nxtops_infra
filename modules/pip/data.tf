data "azurerm_resource_group" "rg" {
  for_each = var.public_ip
  name = each.value.resource_group_name
}