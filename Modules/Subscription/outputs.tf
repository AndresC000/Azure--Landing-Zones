output "subscription_id" {
  value = data.azurerm_subscription.current.subscription_id
}

output "management_group_id" {
  value = azurerm_management_group.management_group_name.id
}

output "resource_group_name" {
  value = azurerm_resource_group.resource_group_name.id
}



