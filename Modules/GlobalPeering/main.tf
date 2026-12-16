###Conexion ida

resource "azurerm_virtual_network_peering" "Ida" {
  resource_group_name = var.resource_group_name_1
  name = var.vnet_peering_name_1
  virtual_network_name = var.virtual_network_name_1
  remote_virtual_network_id = var.remote_virtual_network_2

  allow_gateway_transit = var.allow_gateway_transit

}

resource "azurerm_virtual_network_peering" "regreso" {
  resource_group_name =  var.resource_group_name_2
  name = var.vnet_peering_name_2
  virtual_network_name = var.virtual_network_name_2
  remote_virtual_network_id = var.remote_virtual_network_1
 
  use_remote_gateways = var.remote_gateways
}