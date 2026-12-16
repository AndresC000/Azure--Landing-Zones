resource "azurerm_site_recovery_fabric" "recovery_fab_primary" {
    name = var.primary_site_recovery_name
    resource_group_name = var.resource_group_secondary
    recovery_vault_name = var.recovery_vault_id_name
    location = var.resource_group_primary   
}
resource "azurerm_site_recovery_fabric" "recovery_fab_secondary" {
    name = var.secondary_site_recovery_name
    resource_group_name = var.resource_group_secondary
    recovery_vault_name = var.recovery_vault_id_name
    location = var.resource_group_secondary
}



resource "azurerm_site_recovery_protection_container" "recovery_container_primary" {
    name = var.container_protection_recovery_name
    resource_group_name = var.resource_group_secondary
    recovery_vault_name = var.recovery_vault_id_name
    recovery_fabric_name = azurerm_site_recovery_fabric.recovery_fab_primary.name
}
resource "azurerm_site_recovery_protection_container" "recovery_container_secondary" {
    name = var.container_protection_recovery_name
    resource_group_name = var.resource_group_secondary
    recovery_vault_name = var.recovery_vault_id_name
    recovery_fabric_name = azurerm_site_recovery_fabric.recovery_fab_secondary.name
}



resource "azurerm_site_recovery_replication_policy" "recovery_replication_policy" {
    name = var.replication_policy_name
    resource_group_name = var.resource_group_secondary  ##debe ser la de la region que se use para aplicar la policy
    recovery_vault_name = var.recovery_vault_id_name
    recovery_point_retention_in_minutes = 24 * 60
    application_consistent_snapshot_frequency_in_minutes = 4 * 60
}


resource "azurerm_site_recovery_protection_container_mapping" "container_mapping" {
    name = var.container_mapping_name
    resource_group_name = var.resource_group_secondary
    recovery_vault_name = var.recovery_vault_id_name
    recovery_fabric_name = azurerm_site_recovery_fabric.recovery_fab_primary.name
    recovery_source_protection_container_name = azurerm_site_recovery_protection_container.recovery_container_primary.name
    recovery_target_protection_container_id = azurerm_site_recovery_protection_container.recovery_container_secondary.id
    recovery_replication_policy_id = azurerm_site_recovery_replication_policy.recovery_replication_policy.id
}




