provider "azurerm" {

  features {}
  subscription_id = "3142e9bb-dc6c-403c-9fcf-cbf1d0163394"
}


resource "azurerm_resource_group" "rg01" {
  name = var.rg-name
  location = var.location
  }

resource "azurerm_virtual_network" "vnet01" {
  name                = var.vnet-name
  address_space       = [var.address_space]
  location            = var.location
  resource_group_name = azurerm_resource_group.rg01.name
}

resource "azurerm_subnet" "subnet" {
  name                 = var.subnet-name
  resource_group_name  = var.rg-name
  virtual_network_name = var.vnet-name
  address_prefixes     = ["10.0.1.0/24"]
  depends_on = [ azurerm_resource_group.rg01 ]
}



