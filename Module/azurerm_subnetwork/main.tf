data "azurerm_virtual_network" "example" {
  for_each = var.subnet

  name                = each.value.vnet_name
  resource_group_name = each.value.rg_name
}

resource "azurerm_subnet" "example" {
  for_each             = var.subnet
  name                 = each.value.name
  resource_group_name  = data.azurerm_virtual_network.example[each.key].resource_group_name
  virtual_network_name = data.azurerm_virtual_network.example[each.key].name
  address_prefixes     = each.value.address_prefixes
}