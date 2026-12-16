variable "management_group_name" {
    description = "The name of the management group."
    type        = string
}


variable "subscription_id" {
    description = "The subscription ID."
    type        = string
}

variable "resource_group_name" {
    description = "The name of the resource group."
    type        = string
}

variable "location" {
    description = "The location of the resource group."
    type        = string
}

variable "create_management_group" {
    type = bool
    default = true
}

variable "secondary_region"{
    description = "Secondary region to Resource Groups"
    type = string
    default = null
}

variable "third_region"{
    description = "third region to Resource Groups"
    type = string
    default = null
}