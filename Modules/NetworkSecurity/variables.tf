
###NSG
variable "network_security_group_name" {
  type = string
}
variable "location" {
  type = string
}
variable "resource_group_name" {
  type = string
}

variable "network_security_rule_name" {
  type = string
}

###NSG ASSOCIATION
variable "subnet_id" {
  type = string
}


variable "source_address_prefix" {
  type = string
}

variable "destination_address_prefix" {
    type = string
}

