
module "Naming" {
  source       = "../../Modules/Naming"
  company      = var.company
  environment  = var.environment
  landing_zone = var.landing_zone
}

module "Subscription" {
  source = "../../Modules/Subscription"

  subscription_id         = var.subscription_id
  management_group_name   = var.management_group_name
  create_management_group = var.create_management_group

  resource_group_name = module.Naming.resource_group_name
  location            = var.location
}

module "Networking" {
    source = "../../Modules/Networking"
    resource_group_name = module.Subscription.resource_group_name
    location = var.location
    ###HUB 
    hub_vnet_name = var.hub_vnet_name
    hub_address_space = var.hub_address_space
    subnet_vnet_hub = var.subnet_vnet_hub
    address_prefix_vnet_hub = var.address_prefix_vnet_hub
    ###SPOKE
    spoke_vnet_name = var.spoke_vnet_name
    spoke_address_space = var.address_prefix_vnet_spoke
    subnet_vnet_spoke = var.subnet_vnet_spoke
    address_prefix_vnet_spoke = var.address_prefix_vnet_spoke
    ###PEERING
    vnet1_peering = var.vnet1_peering
    vnet2_peering = var.vnet2_peering

}

module "Identity" {
    source = "../../Modules/Identity"
    subscription_id = var.subscription_id
    lz_owner_display_name = var.lz_owner_display_name
    lz_contributors_display_name = var.lz_contributors_display_name
    lz_readers_display_name = var.lz_readers_display_name
    lz_owner_role_name = var.lz_owner_role_name
    lz_contributors_role_name = var.lz_contributors_role_name
    lz_readers_role_name = var.lz_readers_role_name
    
    ###V2 RBAC

    owner_scope = var.owner_scope
    contributors_scope = var.contributors_scope
    readers_scope = var.readers_scope
} 

module "Governance" {
  source = "../../Modules/Governance"

  subscription_id = var.subscription_id
  environment = var.environment
  owner = var.owner
  business_unit = var.business_unit
  cost_center = var.cost_center

  environment_tag_effect = var.environment_tag_effect
}

module "Security" {
  source = "../../Modules/Security"
  location = var.location
  resource_group_name = module.Naming.resource_group_name
  key_vault_name = var.key_vault_name
  key_vault_lock_name = var.key_vault_lock_name
  enable_purge_protection = var.enable_purge_protection
  enable_key_vault_lock = var.enable_key_vault_lock
  enable_defender = var.enable_defender
  enable_defender_keyvault = var.enable_defender_keyvault
  enable_defender_storage = var.enable_defender_storage
  enable_defender_virtualmachines = var.enable_defender_virtualmachines
}

module "Logging"{
  source = "../../Modules/Logging"

  location = var.location
  resource_group_name = module.Subscription.resource_group_name
  log_analytics_name = module.Naming.log_analytics_workspace_name
  retention_in_days = var.retention_in_days
}

module "Monitoring" {
  source = "../../Modules/Monitoring"

  resource_group_name = module.Subscription.resource_group_name
  action_group_name = var.action_group_name
  action_group_short_name = var.action_group_short_name
  email_receiver_name = var.email_receiver_name
  email_address = var.email_address
  monitoring_diagnostic_setting_name = var.monitoring_diagnostic_setting_name
  enable_keyvault_diagnostic = var.enable_keyvault_diagnostic
  key_vault_id = module.Security.key_vault_id
  log_analytics_id = module.Logging.log_analytics_id

}


module "FinOps" {
  source = "../../Modules/FinOps"
  subscription_id = var.subscription_id
  budget_name = module.Naming.budget_name
  budget_amount = var.budget_amount
  contact_email = module.Monitoring.email_address
  start_date = var.start_date
  end_date = var.end_date  
}
