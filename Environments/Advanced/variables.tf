##Location
variable "location" {
  type = string
  
}
##NAMING
variable "company" {
  type = string
}

variable "landing_zone" {
  type = string
}

## eliminar al llegar a governance
variable "environment" {}
##

##Subscription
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

##Networking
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

  ##Networking-Secondary_region
    ###secondary_region_Hub
variable "secondary_region_hub_vnet_name" {
  description = "Name to Hub VirtualNetwork"
  type        = string
}
variable "secondary_region_hub_address_space" {
  description = "Space address to Hub"
  type        = list(string)
}
variable "secondary_region_subnet_vnet_hub" {
  description = "Name-subnet-Hub"
  type        = string
}
variable "secondary_region_address_prefix_vnet_hub" {
  description = "Address prefix to Vnet Hub"
  type        = list(string)
}


    ###secondary_region_Spoke
variable "secondary_region_spoke_vnet_name" {
  description = "Name to Spoke VirtualNetwork"
  type        = string
}
variable "secondary_region_spoke_address_space" {
  description = "Address Space to Spoke"
  type        = list(string)
}
variable "secondary_region_subnet_vnet_spoke" {
  description = "Name-subnet-Spoke"
  type        = string
}
variable "secondary_region_address_prefix_vnet_spoke" {
  description = "Address prefix to Vnet Spoke"
  type        = list(string)
}

    ###Secondary_region_Vnet-peering
variable "secondary_region_vnet1_peering" {
  description = "Name: hub - spoke"
  type        = string
}

variable "secondary_region_vnet2_peering" {
  description = "Name: spoke - hub"
  type        = string
}

  ##NETWORKING_THIRD_REGION
    ###third_region_Hub
variable "third_region_hub_vnet_name" {
  description = "Name to Hub VirtualNetwork"
  type        = string
}
variable "third_region_hub_address_space" {
  description = "Space address to Hub"
  type        = list(string)
}
variable "third_region_subnet_vnet_hub" {
  description = "Name-subnet-Hub"
  type        = string
}
variable "third_region_address_prefix_vnet_hub" {
  description = "Address prefix to Vnet Hub"
  type        = list(string)
}


    ###third_region_Spoke
variable "third_region_spoke_vnet_name" {
  description = "Name to Spoke VirtualNetwork"
  type        = string
}
variable "third_region_spoke_address_space" {
  description = "Address Space to Spoke"
  type        = list(string)
}
variable "third_region_subnet_vnet_spoke" {
  description = "Name-subnet-Spoke"
  type        = string
}
variable "third_region_address_prefix_vnet_spoke" {
  description = "Address prefix to Vnet Spoke"
  type        = list(string)
}

    ###third_region_Vnet-peering
variable "third_region_vnet1_peering" {
  description = "Name: hub - spoke"
  type        = string
}

variable "third_region_vnet2_peering" {
  description = "Name: spoke - hub"
  type        = string
}

###Hybrid Conection####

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

###GlobalPeering###

variable "resource_group_name_1" {
  type = string
}

variable "resource_group_name_2" {
  type = string
}


## Nombres de los peerings

variable "vnet_peering_name_1" {
  type = string
}

variable "vnet_peering_name_2" {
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

##Restricciones de conexion Vpn Gateway

variable "allow_gateway_transit" {
 type = bool
}

variable "remote_gateways" {
  type = bool
}


##Identity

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
  description = "Scope for owner RBAC assignment"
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

###Governance##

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


##set policy

variable "set_policy_name" {
  type = string  
}


##policy Reference

variable "policy_definition_name" {
  type = string
}
##Policy Remediation
variable "policy_remediation_name" {
  type = string
}

##Allow locations

variable "allow_locations" {
  type = list(string)
  default = [ ]
  
}

##policy reference 
variable "policy_assigment_2_name" {
  type = string
}

variable "enable_advance_governance" {
  type = bool
  default = false
}

###NetworkSecurity##

###NSG
variable "network_security_group_name" {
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

###Security###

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


##v2 Enterprise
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

##Logging##

variable "log_analytics_name" {
    description = "The name of the Azure Log Analytics workspace."
    type        = string
}


variable "retention_in_days"{
    description = "Retention period for Log Analitycs Workspace"
    type = number
    default = 30
}

##Monitoring###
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




###FinOps###

variable "subscription_budget_name" {
  description = "The name of the budget to be created."
  type        = string
}

variable "subscription_budget_amount" {
  description = "The amount for the budget."
  type        = number
}

variable "contact_email" {
  description = "The email address to receive budget notifications."
  type        = string
}


###Resource Group
variable "resource_group_id" {
  type = string
}

variable "value_rg" {
  type = string
}

variable "rg_budget_name" {
  type = string
}

variable "rg_budget_amount" {
  type = string
}

variable "resource_type" {
  type = string
  
}

###Management

variable "management_id" {
  type = string
}

variable "management_budget_name" {
  type = string
}

variable "managemenet_budget_amount" {
  type = string
}

###Backup
### Recovery services vault
variable "recovery_services_vault_name" {
  type = string
}


### Backup Policy vm

variable "backup_policy_vm_name" {
    type = string
}
    
##DisasterRecovery###
## regiones

variable "resource_group_primary" {
  type = string
}

variable "resource_group_secondary" {
  type = string
}


##Site recovery fabric
variable "recovery_vault_id_name" {
  type = string
}
    ##primary
variable "primary_site_recovery_name"{
    type = string
}

variable "primary_recovery_vault_name"{
  type = string
}
variable "primary_location"{
  type = string
}
    ##secondary
variable "secondary_site_recovery_name"{
    type = string
}

variable "secondary_recovery_vault_name"{
  type = string
}
variable "secondary_location"{
  type = string
}

##Site Recovery protection container

variable "container_protection_recovery_name" {
  type = string
}
variable "recovery_fabric_name" {
  type = string
}

##Site recovery replication policy

variable "replication_policy_name" {
  type = string
}

## Recovery protection container mapping

variable "container_mapping_name" {
  type = string
}

variable "recovery_source_protection_container_name" {
  type = string
}

variable "recovery_target_protection_container_id" {
    type = string
  
}