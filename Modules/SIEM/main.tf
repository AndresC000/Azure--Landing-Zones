
resource "azurerm_sentinel_log_analytics_workspace_onboarding" "sentinel_law" {
    workspace_id = var.law_id
    customer_managed_key_enabled = false
}

