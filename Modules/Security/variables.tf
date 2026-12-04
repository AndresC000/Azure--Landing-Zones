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

variable "enable_purge_protection" {
  description = "Enable Key Vault purge protection"
  type        = bool
  default     = true
}
variable "enable_key_vault_lock" {
  description = "Enable Key Vault deletion lock"
  type        = bool
  default     = true
}
variable "enable_defender" {
  description = "Enable Microsoft Defender paid plans"
  type        = bool
  default     = false
}

