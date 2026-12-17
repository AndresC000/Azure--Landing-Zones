
module "Naming" {
  source       = "../../Modules/Naming"
  company      = var.company
  environment  = var.environment
  landing_zone = var.landing_zone
}

module "Subscription" {
  source = "../../Modules/Subscription"

  subscription_id         = var.subscription_id
  location                = var.location
  management_group_name   = var.management_group_name
  create_management_group = var.create_management_group

  resource_group_name = module.Naming.resource_group_name
  secondary_region    = var.secondary_region
  third_region        = var.third_region

}

module "Networking" {
  source              = "../../Modules/Networking"
  resource_group_name = module.Subscription.resource_group_name
  location            = var.location
  ###HUB 
  hub_vnet_name           = var.hub_vnet_name
  hub_address_space       = var.hub_address_space
  subnet_vnet_hub         = var.subnet_vnet_hub
  address_prefix_vnet_hub = var.address_prefix_vnet_hub
  ###SPOKE
  spoke_vnet_name           = var.spoke_vnet_name
  spoke_address_space       = var.address_prefix_vnet_spoke
  subnet_vnet_spoke         = var.subnet_vnet_spoke
  address_prefix_vnet_spoke = var.address_prefix_vnet_spoke
  ###PEERING
  vnet1_peering = var.vnet1_peering
  vnet2_peering = var.vnet2_peering

}

module "Networking_Secondary" {
  source              = "../../Modules/Networking"
  resource_group_name = module.Subscription.second_resource_group_name
  location            = var.secondary_region
  ###SECONDARY_REGION_HUB
  hub_vnet_name           = var.secondary_region_hub_vnet_name
  hub_address_space       = var.secondary_region_hub_address_space
  subnet_vnet_hub         = var.secondary_region_subnet_vnet_hub
  address_prefix_vnet_hub = var.secondary_region_address_prefix_vnet_hub
  ##secondary_region_spoke
  spoke_vnet_name           = var.secondary_region_spoke_vnet_name
  spoke_address_space       = var.secondary_region_spoke_address_space
  subnet_vnet_spoke         = var.secondary_region_subnet_vnet_spoke
  address_prefix_vnet_spoke = var.secondary_region_address_prefix_vnet_spoke
  ###Secondary_region_peering
  vnet1_peering = var.secondary_region_vnet1_peering
  vnet2_peering = var.secondary_region_vnet2_peering
}


module "Networking_third" {
  source              = "../../Modules/Networking"
  resource_group_name = module.Subscription.third_resource_group_name
  location            = var.third_region
  ###THIRD_REGION_HUB
  hub_vnet_name           = var.third_region_hub_vnet_name
  hub_address_space       = var.third_region_hub_address_space
  subnet_vnet_hub         = var.third_region_subnet_vnet_hub
  address_prefix_vnet_hub = var.third_region_address_prefix_vnet_hub
  ##Secondary_region_spoke
  spoke_vnet_name           = var.third_region_spoke_vnet_name
  spoke_address_space       = var.third_region_spoke_address_space
  subnet_vnet_spoke         = var.third_region_subnet_vnet_spoke
  address_prefix_vnet_spoke = var.third_region_address_prefix_vnet_spoke
  ##Secondary_region_peering
  vnet1_peering = var.third_region_vnet1_peering
  vnet2_peering = var.third_region_vnet2_peering
}


module "Hybrid_conection" {
  source                      = "../../Modules/Hybrid-Conection"
  resource_group              = module.Subscription.resource_group_name
  location                    = var.location
  hub_bvnet_name              = module.Networking.vnet_hub_name
  vpn_gateway_name            = var.vpn_gateway_name
  public_ip_gateway_name      = var.public_ip_gateway_name
  subnet_ip_gateway_prefix    = var.subnet_ip_gateway_prefix
  onpremise_public_ip         = var.onpremise_public_ip
  local_network_address_space = var.local_network_address_space
  shared_key                  = var.shared_key
}

module "GlobalPeering_1_2" {
  source = "../../Modules/GlobalPeering"

  resource_group_name_1 = module.Subscription.resource_group_name
  resource_group_name_2 = module.Subscription.second_resource_group_name

  vnet_peering_name_1 = var.vnet_peering_name_1
  vnet_peering_name_2 = var.vnet_peering_name_2

  virtual_network_name_1   = module.Networking.vnet_hub_name
  remote_virtual_network_2 = module.Networking_Secondary.vnet_hub_id
  allow_gateway_transit    = var.allow_gateway_transit

  virtual_network_name_2   = module.Networking_Secondary.vnet_hub_name
  remote_virtual_network_1 = module.Networking.vnet_hub_id
  remote_gateways          = var.remote_gateways

}


module "GlobalPeering_1_3" {
  source                = "../../Modules/GlobalPeering"
  resource_group_name_1 = module.Subscription.resource_group_name
  resource_group_name_2 = module.Subscription.third_resource_group_name

  vnet_peering_name_1 = var.vnet_peering_name_1
  vnet_peering_name_2 = var.vnet_peering_name_2

  virtual_network_name_1   = module.Networking.vnet_hub_name
  remote_virtual_network_2 = module.Networking_third.vnet_hub_id
  allow_gateway_transit    = var.allow_gateway_transit


  virtual_network_name_2   = module.Networking_third.vnet_hub_name
  remote_virtual_network_1 = module.Networking.vnet_hub_id
  remote_gateways          = var.remote_gateways
}

module "Identiy" {
  source                       = "../../Modules/Identity"
  subscription_id              = module.Subscription.subscription_id
  lz_owner_display_name        = var.lz_owner_display_name
  lz_contributors_display_name = var.lz_contributors_display_name
  lz_readers_display_name      = var.lz_readers_display_name

  lz_owner_role_name        = var.lz_owner_role_name
  lz_contributors_role_name = var.lz_contributors_role_name
  lz_readers_role_name      = var.lz_readers_role_name

  owner_scope        = var.owner_scope
  contributors_scope = var.contributors_scope
  readers_scope      = var.readers_scope
}

module "Governance" {
  source = "../../Modules/Governance"

  subscription_id           = module.Subscription.subscription_id
  environment               = var.environment
  owner                     = var.owner
  business_unit             = var.business_unit
  cost_center               = var.cost_center
  environment_tag_effect    = var.environment_tag_effect
  set_policy_name           = var.set_policy_name
  policy_definition_name    = var.policy_definition_name
  policy_remediation_name   = var.policy_remediation_name
  allow_locations           = [var.location, var.secondary_region, var.third_region]
  policy_assigment_2_name   = var.policy_assigment_2_name
  enable_advance_governance = var.enable_advance_governance
}

module "NetworkSecurity_hub1" {
  source = "../../Modules/NetworkSecurity"

  resource_group_name = module.Subscription.resource_group_name
  location            = var.location

  network_security_group_name = var.network_security_group_name
  network_security_rule_name  = var.network_security_rule_name
  source_address_prefix       = module.Networking.hub_address_space_cidr
  destination_address_prefix  = module.Networking.spoke_address_space_cidr

  subnet_id = module.Networking.hub_address_space_cidr
}

module "NetworkSecurity_spoke1" {
  source = "../../Modules/NetworkSecurity"

  resource_group_name = module.Subscription.resource_group_name
  location            = var.location

  network_security_group_name = var.network_security_group_name
  network_security_rule_name  = var.network_security_rule_name
  source_address_prefix       = module.Networking.spoke_address_space_cidr
  destination_address_prefix  = module.Networking.hub_address_space_cidr

  subnet_id = module.Networking.spoke_address_space_cidr
}

module "NetworkSecurity_hub2" {
  source = "../../Modules/NetworkSecurity"

  resource_group_name = module.Subscription.second_resource_group_name
  location            = var.location

  network_security_group_name = var.network_security_group_name
  network_security_rule_name  = var.network_security_rule_name
  source_address_prefix       = module.Networking_Secondary.hub_address_space_cidr
  destination_address_prefix  = module.Networking_Secondary.spoke_address_space_cidr

  subnet_id = module.Networking_Secondary.hub_address_space_cidr
}

module "NetworkSecurity_spoke2" {
  source = "../../Modules/NetworkSecurity"

  resource_group_name = module.Subscription.second_resource_group_name
  location            = var.location

  network_security_group_name = var.network_security_group_name
  network_security_rule_name  = var.network_security_rule_name
  source_address_prefix       = module.Networking_Secondary.spoke_address_space_cidr
  destination_address_prefix  = module.Networking.hub_address_space_cidr

  subnet_id = module.Networking_Secondary.spoke_address_space_cidr
}

module "NetworkSecurity_hub3" {
  source = "../../Modules/NetworkSecurity"

  resource_group_name = module.Subscription.third_resource_group_name
  location            = var.location

  network_security_group_name = var.network_security_group_name
  network_security_rule_name  = var.network_security_rule_name
  source_address_prefix       = module.Networking_third.hub_address_space_cidr
  destination_address_prefix  = module.Networking_third.spoke_address_space_cidr

  subnet_id = module.Networking_third.hub_address_space_cidr
}

module "NetworkSecurity_spoke3" {
  source              = "../../Modules/NetworkSecurity"
  resource_group_name = module.Subscription.third_resource_group_name
  location            = var.location

  network_security_group_name = var.network_security_group_name
  network_security_rule_name  = var.network_security_rule_name
  source_address_prefix       = module.Networking_third.hub_address_space_cidr
  destination_address_prefix  = module.Networking_third.spoke_address_space_cidr

  subnet_id = module.Networking_third.spoke_address_space_cidr
}

module "Security" {
  source                          = "../../Modules/Security"
  resource_group_name             = module.Subscription.resource_group_name
  location                        = var.location
  key_vault_name                  = var.key_vault_name
  key_vault_lock_name             = var.key_vault_lock_name
  enable_purge_protection         = var.enable_purge_protection
  enable_key_vault_lock           = var.enable_key_vault_lock
  enable_defender                 = var.enable_defender
  enable_defender_keyvault        = var.enable_defender_keyvault
  enable_defender_storage         = var.enable_defender_storage
  enable_defender_virtualmachines = var.enable_defender_virtualmachines
}

module "Logging" {
  source = "../../Modules/Logging"

  resource_group_name = module.Subscription.resource_group_name
  location            = var.location

  log_analytics_name = var.log_analytics_name
  retention_in_days  = var.retention_in_days
}

module "Monitoring" {
  source = "../../Modules/Monitoring"

  resource_group_name                = module.Subscription.resource_group_name
  action_group_name                  = var.action_group_name
  action_group_short_name            = var.action_group_short_name
  email_receiver_name                = var.email_receiver_name
  email_address                      = var.email_address
  monitoring_diagnostic_setting_name = var.monitoring_diagnostic_setting_name
  enable_keyvault_diagnostic         = var.enable_keyvault_diagnostic
  key_vault_id                       = module.Security.key_vault_id
  log_analytics_id                   = module.Logging.log_analytics_id
}

module "FinOps_Subscription" {
  source = "../../Modules/FinOps"

  contact_email = module.Monitoring.email_address

  ###Subscription
  subscription_id            = module.Subscription.subscription_id
  subscription_budget_name   = var.subscription_budget_name
  subscription_budget_amount = var.subscription_budget_amount

  ###Management
  management_id             = var.management_id
  management_budget_name    = var.management_budget_name
  managemenet_budget_amount = var.managemenet_budget_amount

  ##Resource_Group
  rg_budget_name    = var.rg_budget_name
  rg_budget_amount  = var.rg_budget_amount
  resource_group_id = module.Subscription.resource_group_id
  value_rg          = module.Subscription.resource_group_id

  resource_type = module.Monitoring.action_group_id
}

module "Backup" {
  source = "../../Modules/Backup"

  resource_group_name          = module.Subscription.resource_group_name
  location                     = var.location
  recovery_services_vault_name = var.recovery_services_vault_name
  backup_policy_vm_name        = var.backup_policy_vm_name
}

module "DisasterRecovery_R1" {
  source                 = "../../Modules/DisasterRecovery"
  resource_group_name    = module.Subscription.second_resource_group_name
  recovery_vault_id_name = module.Backup.recovery_vault_name
  location               = module.Subscription.resource_group_location

}

module "DisasterRecovery_R2" {
  source                 = "../../Modules/DisasterRecovery"
  resource_group_name    = module.Subscription.second_resource_group_name
  recovery_vault_id_name = module.Backup.recovery_vault_name
  location               = module.Subscription.second_resource_group_location
}

module "DR_policy_mapping" {
  source                                    = "../../Modules/DR_policy_mapping"
  resource_group_name                       = module.Subscription.second_resource_group_name
  recovery_vault_id_name                    = module.Backup.recovery_vault_name
  recovery_fabric_name                      = module.DisasterRecovery_R1.recovery_fabric_name
  recovery_source_protection_container_name = module.DisasterRecovery_R1.recovery_source_protection_container_name
  recovery_target_protection_container_id   = module.DisasterRecovery_R2.recovery_source_protection_container_id
}

module "SIEM" {
  source = "../../Modules/SIEM"
  law_id = module.Logging.log_analytics_id
}

