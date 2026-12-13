data "azurerm_subnet" "example" {
  for_each = var.virtual_machine

  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}

resource "azurerm_public_ip" "example" {
  for_each            = var.virtual_machine
  name                = each.value.public_ip_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  allocation_method   = each.value.public_ip_allocation_method
  sku                 = each.value.public_ip_sku
}

resource "azurerm_network_interface" "example" {
  for_each            = var.virtual_machine
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                          = each.value.ip_configuration_name
    subnet_id                     = data.azurerm_subnet.example[each.key].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.example[each.key].id
  }
}

resource "azurerm_network_security_group" "example" {
  for_each            = var.virtual_machine
  name                = each.value.nsg_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  security_rule {
    name                       = "Allow-SSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = each.value.nsg_source_address_prefix
    destination_address_prefix = "*"
  }
}

resource "azurerm_network_interface_security_group_association" "example" {
  for_each                  = var.virtual_machine
  network_interface_id      = azurerm_network_interface.example[each.key].id
  network_security_group_id = azurerm_network_security_group.example[each.key].id
}

resource "azurerm_linux_virtual_machine" "example" {
  for_each                        = var.virtual_machine
  name                            = each.value.name
  location                        = each.value.location
  resource_group_name             = each.value.rg_name
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  admin_password                  = var.admin_password
  network_interface_ids           = [azurerm_network_interface.example[each.key].id]
  disable_password_authentication = false

  os_disk {
    caching              = each.value.os_disk_caching
    storage_account_type = each.value.os_disk_storage_account_type
  }

  source_image_reference {
    publisher = each.value.image_publisher
    offer     = each.value.image_offer
    sku       = each.value.image_sku
    version   = each.value.image_version
  }

}