variable "resource_group_name_1" {
  type = string
}

variable "resource_group_name_2" {
  type = string
}

## Peering de ida

variable "virtual_network_name_1" {
  type = string
}

variable "remote_virtual_network_2" {
  type = string
}

## Peering de vuelta

variable "virtual_network_name_2" {
  type = string
}

variable "remote_virtual_network_1" {
  type = string
}

## Nombres de los peerings

variable "vnet_peering_name_1" {
  type = string
}

variable "vnet_peering_name_2" {
  type = string
}

##Restricciones de conexion Vpn Gateway

variable "allow_gateway_transit" {
 type = bool
}

variable "remote_gateways" {
  type = bool
}