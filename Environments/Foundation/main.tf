module "Naming" {
  source       = "../../Modules/Naming"
  company      = var.company
  environment  = var.environment
  landing_zone = var.landing_zone
}

module "Subscription" {
  source                  = "../../Modules/Subscription"
  subscription_id         = var.subscription_id
  management_group_name   = var.management_group_name
  create_management_group = var.create_management_group
  resource_group_name     = module.Naming.resource_group_name
  location                = var.location
}

module "Security" {
  source              = "../../Modules/Security"
  location            = var.location
  resource_group_name = module.Subscription.resource_group_name
  key_vault_name      = module.Naming.key_vault_name
  key_vault_lock_name = module.Naming.key_vault_lock_name
}

module "Identity" {
  source                       = "../../Modules/Identity"
  subscription_id              = var.subscription_id
  lz_owner_display_name        = var.lz_owner_display_name
  lz_contributors_display_name = var.lz_contributors_display_name
  lz_readers_display_name      = var.lz_readers_display_name
  lz_owner_role_name           = var.lz_owner_role_name
  lz_contributors_role_name    = var.lz_contributors_role_name
  lz_readers_role_name         = var.lz_readers_role_name
}

module "Governance" {
  source          = "../../Modules/Governance"
  subscription_id = var.subscription_id
  environment     = var.environment
  owner           = var.owner
  business_unit   = var.business_unit
  cost_center     = var.cost_center
}

module "Logging" {
  source              = "../../Modules/Logging"
  resource_group_name = module.Subscription.resource_group_name
  location            = var.location
  log_analytics_name  = module.Naming.log_analytics_workspace_name
}

module "Monitoring" {
  source                  = "../../Modules/Monitoring"
  resource_group_name     = module.Subscription.resource_group_name
  action_group_name       = var.action_group_name
  action_group_short_name = var.action_group_short_name
  email_receiver_name     = var.email_receiver_name
  email_address           = var.email_address
}

module "FinOps" {
  source          = "../../Modules/FinOps"
  subscription_id = var.subscription_id
  budget_name     = module.Naming.budget_name
  budget_amount   = var.budget_amount
  contact_email   = module.Monitoring.email_address
  start_date      = var.start_date
  end_date        = var.end_date
}
