
resource "azurerm_monitor_action_group" "action_group" {
  name                = var.action_group_name
  resource_group_name = var.resource_group_name
  short_name          = var.action_group_short_name

  email_receiver {
    name                    = var.email_receiver_name
    email_address           = var.email_address

  }
}
resource "azurerm_monitor_diagnostic_setting" "keyvault_montoring" {
  count = var.enable_keyvault_diagnostic ? 1 : 0
  name               = var.monitoring_diagnostic_setting_name
  target_resource_id = var.key_vault_id
  storage_account_id = var.log_analytics_id

  enabled_log {
    category = "AuditEvent"
  }

  enabled_metric {
    category = "AllMetrics"
  }
}