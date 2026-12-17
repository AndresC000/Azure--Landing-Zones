resource "azurerm_site_recovery_fabric" "recovery_fab" {
    name = "recovery_fabric_lz"
    resource_group_name = var.resource_group_name
    recovery_vault_name = var.recovery_vault_id_name
    location = var.resource_group_name   
    }


resource "azurerm_site_recovery_protection_container" "recovery_container" {
    name = "recovery_protection_container_lz"
    resource_group_name = var.resource_group_name
    recovery_vault_name = var.recovery_vault_id_name
    recovery_fabric_name = azurerm_site_recovery_fabric.recovery_fab.name
    }









