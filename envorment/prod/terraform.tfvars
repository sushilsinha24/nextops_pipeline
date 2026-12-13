resource_group = {
  app-next-hop-prod = {
    name     = "app-next-hop-prod-rg"
    location = "Central India"
  }
}

storage_account = {
  app-next-hop-prod = {
    name                     = "appnexthopprodsa"
    location                 = "Central India"
    rg_name                  = "app-next-hop-prod-rg"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    container_name           = "app-next-hop-prod-container"
  }
}

virtual_network = {
  app-next-hop-prod = {
    name          = "app-next-hop-prod-vnet"
    location      = "Central India"
    rg_name       = "app-next-hop-prod-rg"
    address_space = ["10.2.0.0/16"]
  }
}

subnet = {
  app-next-hop-prod = {
    name             = "app-next-hop-prod-subnet"
    rg_name          = "app-next-hop-prod-rg"
    vnet_name        = "app-next-hop-prod-vnet"
    address_prefixes = ["10.2.1.0/24"]
  }
}

virtual_machine = {
  app-next-hop-prod = {
    name                         = "app-next-hop-prod-vm"
    location                     = "Central India"
    rg_name                      = "app-next-hop-prod-rg"
    size                         = "Standard_B1s"
    admin_username               = "azureuser"
    public_ip_name               = "app-next-hop-prod-pip"
    public_ip_allocation_method  = "Static"
    public_ip_sku                = "Standard"
    nic_name                     = "app-next-hop-prod-nic"
    ip_configuration_name        = "app-next-hop-prod-ip-config"
    subnet_name                  = "app-next-hop-prod-subnet"
    vnet_name                    = "app-next-hop-prod-vnet"
    nsg_name                     = "app-next-hop-prod-nsg"
    nsg_source_address_prefix    = "*"
    os_disk_caching              = "ReadWrite"
    os_disk_storage_account_type = "Standard_LRS"
    image_publisher              = "Canonical"
    image_offer                  = "0001-com-ubuntu-server-jammy"
    image_sku                    = "22_04-lts-gen2"
    image_version                = "latest"
  }
}