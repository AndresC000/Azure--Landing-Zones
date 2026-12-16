###Hybrid Conection

variable "location" {}
variable "resource_group" {}
variable "hub_bvnet_name" {}

###Vpn_gateway
variable "vpn_gateway_name" {
  description = "Name to VPN-Gateway"
  type = string
}


##Public ip
variable "public_ip_gateway_name" {
  type = string
}
variable "subnet_ip_gateway_prefix" {
  type = list(string)
}

variable "onpremise_public_ip" {
    type =string
  
}

##Local Network "Onpremises"
variable "local_network_address_space"{
    type = list(string)
}

variable "shared_key" {
  type = string
  sensitive = true
}




