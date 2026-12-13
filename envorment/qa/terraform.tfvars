resource_group = {
  app-next-hop-qa = {
    name     = "app-next-hop-qa-rg"
    location = "Central India"
  }
}

storage_account = {
  app-next-hop-qa = {
    name                     = "appnexthopqasa"
    location                 = "Central India"
    rg_name                  = "app-next-hop-qa-rg"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    container_name           = "app-next-hop-qa-container"
  }
}

virtual_network = {
  app-next-hop-qa = {
    name          = "app-next-hop-qa-vnet"
    location      = "Central India"
    rg_name       = "app-next-hop-qa-rg"
    address_space = ["10.1.0.0/16"]
  }
}

subnet = {
  app-next-hop-qa = {
    name             = "app-next-hop-qa-subnet"
    rg_name          = "app-next-hop-qa-rg"
    vnet_name        = "app-next-hop-qa-vnet"
    address_prefixes = ["10.1.1.0/24"]
  }
}

virtual_machine = {
  app-next-hop-qa = {
    name                         = "app-next-hop-qa-vm"
    location                     = "Central India"
    rg_name                      = "app-next-hop-qa-rg"
    size                         = "Standard_B1s"
    admin_username               = "azureuser"
    public_ip_name               = "app-next-hop-qa-pip"
    public_ip_allocation_method  = "Static"
    public_ip_sku                = "Standard"
    nic_name                     = "app-next-hop-qa-nic"
    ip_configuration_name        = "app-next-hop-qa-ip-config"
    subnet_name                  = "app-next-hop-qa-subnet"
    vnet_name                    = "app-next-hop-qa-vnet"
    nsg_name                     = "app-next-hop-qa-nsg"
    nsg_source_address_prefix    = "*"
    os_disk_caching              = "ReadWrite"
    os_disk_storage_account_type = "Standard_LRS"
    image_publisher              = "Canonical"
    image_offer                  = "0001-com-ubuntu-server-jammy"
    image_sku                    = "22_04-lts-gen2"
    image_version                = "latest"
  }
}