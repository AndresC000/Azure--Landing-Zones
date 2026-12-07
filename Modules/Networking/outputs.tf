output "vnet_hub_id" {
  value = azurerm_virtual_network.hub.id
}

output "vnet_spoke_id" {
  value = azurerm_virtual_network.spoke.id
}