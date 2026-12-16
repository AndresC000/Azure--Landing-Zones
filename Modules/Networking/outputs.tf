output "vnet_hub_id" {
  value = azurerm_virtual_network.hub.id
}

output "vnet_spoke_id" {
  value = azurerm_virtual_network.spoke.id
}

output "vnet_hub_name" {
  value = azurerm_virtual_network.hub.name
}

###NSG
output "hub_address_space_cidr" {
  value = var.subnet_vnet_hub
}

output "spoke_address_space_cidr" {
  value = var.subnet_vnet_spoke 
}

