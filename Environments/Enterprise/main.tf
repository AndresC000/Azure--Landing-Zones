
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


