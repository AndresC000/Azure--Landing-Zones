
output "recovery_fabric_name" {
  value = azurerm_site_recovery_fabric.recovery_fab.name
}

output "recovery_source_protection_container_name" {
  value = azurerm_site_recovery_protection_container.recovery_container.name
}

output "recovery_source_protection_container_id" {
  value =azurerm_site_recovery_protection_container.recovery_container.id
}


