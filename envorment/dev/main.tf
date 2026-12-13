module "resource_group" {
  source = "../../Module/azurerm_resource_group"

  resource_group = var.resource_group
}

module "storage_account" {
  source = "../../Module/azurerm_storage_account"

  storage_account = var.storage_account

  depends_on = [module.resource_group]
}

module "virtual_network" {
  source = "../../Module/azurerm_virtual_network"

  virtual_network = var.virtual_network

  depends_on = [module.resource_group]
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../Module/azurerm_subnetwork"

  subnet = var.subnet

}

module "virtual_machine" {
  source = "../../Module/azurerm_virtual_mashin"

  virtual_machine = var.virtual_machine
  admin_password  = var.admin_password

  depends_on = [module.subnet]
}