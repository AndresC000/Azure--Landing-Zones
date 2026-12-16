resource "azurerm_network_security_group" "nsg" {
name = var.network_security_group_name
location = var.location
resource_group_name = var.resource_group_name

security_rule  {
    name = var.network_security_rule_name
    priority                   = 100
    direction                  = "Inbound"
    access                     = "*"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = var.source_address_prefix
    destination_address_prefix = var.destination_address_prefix
  } 
}

resource "azurerm_subnet_network_security_group_association" "subnet_nsg" {
  subnet_id = var.subnet_id
  network_security_group_id = azurerm_network_security_group.nsg.id
}
