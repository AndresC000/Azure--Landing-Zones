###Networking

variable "location" {
  description = "Azure Region Location"
  type        = string
}
###Hub
variable "hub_vnet_name" {
  description = "Name to Hub VirtualNetwork"
  type        = string
}
variable "hub_address_space" {
  description = "Space address to Hub"
  type        = list(string)
}
variable "subnet_vnet_hub" {
  description = "Name-subnet-Hub"
  type        = string
}
variable "address_prefix_vnet_hub" {
  description = "Address prefix to Vnet Hub"
  type        = list(string)
}


###Spoke
variable "spoke_vnet_name" {
  description = "Name to Spoke VirtualNetwork"
  type        = string
}
variable "spoke_address_space" {
  description = "Address Space to Spoke"
  type        = list(string)
}
variable "subnet_vnet_spoke" {
  description = "Name-subnet-Spoke"
  type        = string
}
variable "address_prefix_vnet_spoke" {
  description = "Address prefix to Vnet Spoke"
  type        = list(string)
}


###Vnet-peering
variable "vnet1_peering" {
  description = "Name: hub - spoke"
  type        = string
}

variable "vnet2_peering" {
  description = "Name: spoke - hub"
  type        = string
}

##NAMING
variable "company" {
  type = string
}

variable "environment" {
  type = string
}

variable "landing_zone" {
  type = string
}

##SUBSCRIPTION

variable "subscription_id" {
  type = string
}
variable "management_group_name" {
  type = string
}
variable "create_management_group" {
  type    = bool
  default = true
}





