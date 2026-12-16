resource "azurerm_public_ip" "public_ip" {
    name = var.public_ip_gateway_name
    resource_group_name = var.resource_group
    location = var.location
    allocation_method = "Static"
    sku = "Standard"
}

output "public_ip_id" {
  value = azurerm_public_ip.public_ip.id
}

resource "azurerm_subnet" "subnet_gateway" {
    name = "GatewaySubnet"
    resource_group_name = var.resource_group
    virtual_network_name = var.hub_bvnet_name
    address_prefixes = var.subnet_ip_gateway_prefix
}



### Partes para Hybrid Conectivity
resource "azurerm_virtual_network_gateway" "vpn_gateway" {
    name = var.vpn_gateway_name
    location = var.location
    resource_group_name = var.resource_group

    type = "Vpn"
    vpn_type = "RouteBased"

    active_active = false
    bgp_enabled = false
    sku = "VpnGw1"

    ip_configuration {
      name = "vpnGatewayConfig" 
      public_ip_address_id =  azurerm_public_ip.public_ip.id
      private_ip_address_allocation = "Dynamic"
      subnet_id = azurerm_subnet.subnet_gateway.id
    }
}

resource "azurerm_local_network_gateway" "local_network" {
    name = "Local"
    resource_group_name = var.resource_group
    location = var.location
    gateway_address = var.onpremise_public_ip
    address_space = var.local_network_address_space
}

##Hybrid Conection
resource "azurerm_virtual_network_gateway_connection" "onpremise" {
    name = "onpremise"
    location =  var.location
    resource_group_name = var.resource_group
    type = "IPsec"
    virtual_network_gateway_id = azurerm_virtual_network_gateway.vpn_gateway.id
    local_network_gateway_id = azurerm_local_network_gateway.local_network.id
    shared_key = var.shared_key
}



