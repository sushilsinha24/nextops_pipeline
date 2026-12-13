resource_group = {
  app-next-hop = {
    name     = "app-next-hop-rg"
    location = "Central India"
  }
}

storage_account = {
  app-next-hop = {
    name                     = "appnexthopdevsa"
    location                 = "Central India"
    rg_name                  = "app-next-hop-rg"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    container_name           = "app-next-hop-container"
  }
}

virtual_network = {
  app-next-hop = {
    name          = "app-next-hop-vnet"
    location      = "Central India"
    rg_name       = "app-next-hop-rg"
    address_space = ["10.0.0.0/16"]
  }
}

subnet = {
  app-next-hop = {
    name             = "app-next-hop-subnet"
    rg_name          = "app-next-hop-rg"
    vnet_name        = "app-next-hop-vnet"
    address_prefixes = ["10.0.1.0/24"]
  }
}

virtual_machine = {
  app-next-hop = {
    name                         = "app-next-hop-vm"
    location                     = "Central India"
    rg_name                      = "app-next-hop-rg"
    size                         = "Standard_B1s"
    admin_username               = "azureuser"
    public_ip_name               = "app-next-hop-pip"
    public_ip_allocation_method  = "Static"
    public_ip_sku                = "Standard"
    nic_name                     = "app-next-hop-nic"
    ip_configuration_name        = "app-next-hop-ip-config"
    subnet_name                  = "app-next-hop-subnet"
    vnet_name                    = "app-next-hop-vnet"
    nsg_name                     = "app-next-hop-nsg"
    nsg_source_address_prefix    = "*"
    os_disk_caching              = "ReadWrite"
    os_disk_storage_account_type = "Standard_LRS"
    image_publisher              = "Canonical"
    image_offer                  = "0001-com-ubuntu-server-jammy"
    image_sku                    = "22_04-lts-gen2"
    image_version                = "latest"
  }
}