
resource "azurerm_resource_group" "resource_group" {
  name     = "terraform"
  location = "eastus"
}

# create vnets

module "vnet" {
  source              = "./modules/module_vnet"
  vnet_name           = "vm-vnet"
  address_space       = "10.0.0.0/16"
  subnets             = var.subnets
  resource_group_name = azurerm_resource_group.resource_group.name
  location            = azurerm_resource_group.resource_group.location
  nsg_name            = "vm-nsg"
}


# create nic

module "nic" {
  source              = "./modules/module_nic"
  nic_name            = var.nic_name
  location            = azurerm_resource_group.resource_group.location
  resource_group_name = azurerm_resource_group.resource_group.name
  subnet_id           = module.vnet.subnet_id
  public_ip_name      = "vm-public-ip"
}

# create vm

module "vm" {
  source              = "./modules/module_vm"
  vm_name             = "tf-vm"
  location            = azurerm_resource_group.resource_group.location
  resource_group_name = azurerm_resource_group.resource_group.name
  nic_id              = module.nic.id
  vm_size             = "Standard_D2s_v3"
  username            = "azureuser"
}