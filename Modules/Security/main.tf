
data "azurerm_client_config" "current" {}
resource "azurerm_key_vault" "key_vault" {
  name                = var.key_vault_name
  location            = var.location
  resource_group_name = var.resource_group_name
  tenant_id          = data.azurerm_client_config.current.tenant_id
    sku_name            = "standard"
    soft_delete_retention_days = 7
    enable_purge_protection     = true
    rbac_authorization_enabled = true
}

resource "azurerm_management_lock" "key_vault_lock" {
  name               = var.key_vault_lock_name
  scope              = azurerm_key_vault.key_vault.id
  lock_level         = "CanNotDelete"
  notes              = "This lock prevents accidental deletion of the Key Vault."
}

resource "azurerm_security_center_subscription_pricing" "keyvault" {
    resource_type = "KeyVault"
  tier = "Standard"
  
}
resource "azurerm_security_center_subscription_pricing" "storage" {
    resource_type = "storageAccounts"
  tier = "Standard"
}
resource "azurerm_security_center_subscription_pricing" "virtualmachines" {
    resource_type = "VirtualMachines"
  tier = "Standard"
  
}


