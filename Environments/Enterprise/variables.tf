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

##IDENTITY
variable "lz_owner_display_name" {
  description = "The display name for the LZ Owner group"
  type        = string
}

variable "lz_contributors_display_name" {
  description = "The display name for the LZ Contributors group"
  type        = string
}

variable "lz_readers_display_name" {
  description = "The display name for the LZ Readers group"
  type        = string
}

variable "lz_owner_role_name" {
  description = "The name of the LZ Owner role"
  type        = string
}
variable "lz_contributors_role_name" {
  description = "The name of the LZ Contributors role"
  type        = string
}
variable "lz_readers_role_name" {
  description = "The name of the LZ Readers role"
  type        = string
}

### RBAC Avanzado
variable "owner_scope" {
  description = "Scope for owners RBAC assignment"
  type = string
  default = null
}

variable "contributors_scope" {
  description = "Scope for contributors RBAC assignment"
  type = string
  default = null
}

variable "readers_scope" {
  description = "Scope for reader RBAC assignment"
  type = string
  default = null
}

##Governance
variable "environment" {
  description = "The environment for the deployment (e.g., dev, staging, prod)"
  type        = string
}

variable "owner" {
  description = "The owner of the deployment"
  type        = string
}

variable "business_unit" {
  description = "The business unit associated with the deployment"
  type        = string
}

variable "cost_center" {
  description = "The cost center associated with the deployment"
  type        = string
}

variable "environment_tag_effect" {
  description = "Effect of the Environment tag policy"
  type = string
  default = "audit"
}

###Security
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

variable "enable_defender_keyvault" {
  description = "Enable Defender for KeyVault"
  type = bool
  default = null
}

variable "enable_defender_storage" {
  description = "Enable Defender fot Storage"
  type = bool
  default = null
}

variable "enable_defender_virtualmachines" {
  description = "Enable Defender for Vitual Machines"
  type = bool
  default = null
}

###Logging

variable "log_analytics_name" {
    description = "The name of the Azure Log Analytics workspace."
    type        = string
}


variable "retention_in_days"{
    description = "Retention period for Log Analitycs Workspace"
    type = number
    default = 30
}

##Monitoring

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
  type = bool
  default = false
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

##FinOps

variable "budget_name" {
  description = "The name of the budget to be created."
  type        = string
}

variable "budget_amount" {
  description = "The amount for the budget."
  type        = number
}

variable "contact_email" {
  description = "The email address to receive budget notifications."
  type        = string
}

variable "start_date" {
  description = "The start date for the budget period in YYYY-MM-DD format."
  type        = string
}
variable "end_date" {
  description = "The end date for the budget period in YYYY-MM-DD format."
  type        = string
}





