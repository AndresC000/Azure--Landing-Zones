resource "azuread_group" "lz_owner" {
  display_name     = var.lz_owner_display_name
  security_enabled = true
}

resource "azuread_group" "lz_contributors" {
  display_name     = var.lz_contributors_display_name
  security_enabled = true
}

resource "azuread_group" "lz_readers" {
  display_name     = var.lz_readers_display_name
  security_enabled = true
}


data "azurerm_subscription" "current" {
  subscription_id = var.subscription_id
}

resource "azurerm_role_assignment" "lz_owner_role_assignment" {
  scope                = var.owner_scope != null ? var.owner_scope : data.azurerm_subscription.current.id 
  role_definition_name = "Owner"
  principal_id         = azuread_group.lz_owner.id
}

resource "azurerm_role_assignment" "lz_contributors_role_assignment" {
  scope                = var.contributors_scope != null ? var.contributors_scope : data.azurerm_subscription.current.id
  role_definition_name = "Contributor"
  principal_id         = azuread_group.lz_contributors.id
}

resource "azurerm_role_assignment" "lz_readers_role_assignment" {
  scope                = var.readers_scope != null ? var.readers_scope : data.azurerm_subscription.current.id 
  role_definition_name = "Reader"
  principal_id         = azuread_group.lz_readers.id
}