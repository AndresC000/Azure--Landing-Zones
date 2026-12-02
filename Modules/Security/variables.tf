variable "location" {
    description = "The Azure region where the resources will be deployed."
    type        = string
}

variable "resource_group_name" {
    description = "The name of the resource group."
    type        = string
}

variable "key_vault_name" {
    description = "The name of the Key Vault."
    type        = string
}

variable "key_vault_lock_name" {
    description = "The name of the management lock."
    type        = string
}


