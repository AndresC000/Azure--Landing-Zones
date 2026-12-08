
data "azurerm_client_config" "current" {}
resource "azurerm_key_vault" "key_vault" {
  name                = var.key_vault_name
  location            = var.location
  resource_group_name = var.resource_group_name
  tenant_id          = data.azurerm_client_config.current.tenant_id
    sku_name            = "standard"
    soft_delete_retention_days = 7
    purge_protection_enabled = var.enable_purge_protection
    rbac_authorization_enabled = true
}

resource "azurerm_management_lock" "key_vault_lock" {
  count =var.enable_key_vault_lock ? 1 : 0
  name               = var.key_vault_lock_name
  scope              = azurerm_key_vault.key_vault.id
  lock_level         = "CanNotDelete"
  notes              = "This lock prevents accidental deletion of the Key Vault."
}

resource "azurerm_security_center_subscription_pricing" "keyvault" {
  count = (var.enable_defender_keyvault != null ? (var.enable_defender_keyvault ? 1 : 0) : (var.enable_defender ? 1 : 0))
  resource_type = "KeyVaults"
  tier = "Standard"
}
resource "azurerm_security_center_subscription_pricing" "storage" {
  count = (var.enable_defender_storage !=null ? (var.enable_defender_storage ? 1 : 0) : (var.enable_defender ? 1 : 0))
  resource_type = "StorageAccounts"
  tier = "Standard"
}
resource "azurerm_security_center_subscription_pricing" "virtualmachines" {
  count = (var.enable_defender_virtualmachines !=null ? (var.enable_defender_virtualmachines ? 1 : 0) : (var.enable_defender ? 1 : 0))
  resource_type = "VirtualMachines"
  tier = "Standard"
  
}


