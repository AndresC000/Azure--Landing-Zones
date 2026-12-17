
resource "azurerm_site_recovery_replication_policy" "recovery_replication_policy" {
    name = "recovery_replication_policy_lz"
    resource_group_name = var.resource_group_name  ##debe ser la de la region que se use para aplicar la policy
    recovery_vault_name = var.recovery_vault_id_name
    recovery_point_retention_in_minutes = 24 * 60
    application_consistent_snapshot_frequency_in_minutes = 4 * 60
}


resource "azurerm_site_recovery_protection_container_mapping" "container_mapping" {
    name = "recovery_protection_container_mapping"
    resource_group_name = var.resource_group_name
    recovery_vault_name = var.recovery_vault_id_name
    recovery_fabric_name = var.recovery_fabric_name
    recovery_source_protection_container_name = var.recovery_source_protection_container_name
    recovery_target_protection_container_id = var.recovery_target_protection_container_id
    recovery_replication_policy_id = azurerm_site_recovery_replication_policy.recovery_replication_policy.id
}

