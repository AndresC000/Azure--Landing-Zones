resource "azurerm_management_group" "management_group_name" {
  count = var.create_management_group ? 1 : 0
  name = var.management_group_name
}

data "azurerm_subscription" "current" {
  subscription_id = var.subscription_id
}

resource "azurerm_resource_group" "resource_group_name" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_resource_group" "resource_group_secondary_region" {
  count = var.secondary_region != null ? 1 : 0
  name = "${var.resource_group_name}-secondary"
  location = var.secondary_region
}

resource "azurerm_resource_group" "resource_group_third_region" {
  count = var.third_region != null ? 1 : 0
  name = "${var.resource_group_name}-third"
  location = var.third_region
}
