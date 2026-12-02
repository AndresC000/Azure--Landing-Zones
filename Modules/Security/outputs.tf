output "key_vault_name" {
    value = azurerm_key_vault.key_vault.name
}

output "key_vault_id" {
    value = azurerm_key_vault.key_vault.id 
}

output "key_vault_lock_id" {
    value = azurerm_management_lock.key_vault_lock.id
}

output "security_center_pricing_keyvault_id" {
    value = azurerm_security_center_subscription_pricing.keyvault.id
}

output "security_center_pricing_storage_id" {
    value = azurerm_security_center_subscription_pricing.storage.id
}

output "security_center_pricing_virtualmachines_id" {
    value = azurerm_security_center_subscription_pricing.virtualmachines.id
}

