output "key_vault_name" {
  value = azurerm_key_vault.key_vault.name
}

output "key_vault_id" {
  value = azurerm_key_vault.key_vault.id
}

output "key_vault_lock_id" {
  value = var.enable_key_vault_lock ? azurerm_management_lock.key_vault_lock[0].id : null
}


output "security_center_pricing_keyvault_id" {
  value = var.enable_defender ? azurerm_security_center_subscription_pricing.keyvault[0].id : null
}


output "security_center_pricing_storage_id" {
  value = var.enable_defender ? azurerm_security_center_subscription_pricing.storage[0].id : null
}

output "security_center_pricing_virtualmachines_id" { 
  value = try(azurerm_security_center_subscription_pricing.virtualmachines[0].id, null)
  }

