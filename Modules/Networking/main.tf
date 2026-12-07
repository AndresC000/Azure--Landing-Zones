
###HUB
resource "azurerm_virtual_network" "hub" {
  resource_group_name = var.resource_group_name
  location            = var.location
  name                = var.hub_vnet_name
  address_space       = var.hub_address_space


}
resource "azurerm_subnet" "subnet_hub" {
  name                 = var.subnet_vnet_hub
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = var.address_prefix_vnet_hub
}

###SPOKE
resource "azurerm_virtual_network" "spoke" {
  resource_group_name = var.resource_group_name
  location            = var.location
  name                = var.spoke_vnet_name
  address_space       = var.spoke_address_space
}
resource "azurerm_subnet" "subnet_spoke" {
  name                 = var.subnet_vnet_spoke
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.spoke.name
  address_prefixes     = var.address_prefix_vnet_spoke
}


###PEERING
resource "azurerm_virtual_network_peering" "hub_spoke" {
  name                      = var.vnet1_peering
  resource_group_name       = var.resource_group_name
  virtual_network_name      = azurerm_virtual_network.hub.name
  remote_virtual_network_id = azurerm_virtual_network.spoke.id

}

resource "azurerm_virtual_network_peering" "spoke_hub" {
  name                      = var.vnet2_peering
  resource_group_name       = var.resource_group_name
  virtual_network_name      = azurerm_virtual_network.spoke.name
  remote_virtual_network_id = azurerm_virtual_network.hub.id
}
