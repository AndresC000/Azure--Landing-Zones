variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "action_group_name" {
  description = "The name of the action group"
  type        = string
}

variable "action_group_short_name" {
  description = "The short name of the action group"
  type        = string
}

variable "email_receiver_name" {
  description = "The name of the email receiver"
  type        = string
}

variable "email_address" {
  description = "The email address for the email receiver"
  type        = string
}

##monitoring v2

variable "monitoring_diagnostic_setting_name" {
  description = "Name for monitoring diagnostic setting"
  type = string
}
variable "enable_keyvault_diagnostic" {
  type = bool
  default = false
}

##target resource 
variable "key_vault_id"{
  description = "Id for key resource to Security"
  type = string
  default = null
}
##storage account
variable "log_analytics_id"{
  description = "Id to campure metrics for Logging"
  type = string
  default = null
}
