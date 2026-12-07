output "subscription_id" {
  value = data.azurerm_subscription.current.subscription_id
}

output "management_group_id" {
  value = var.create_management_group ? azurerm_management_group.management_group_name[0].id : null
}

output "resource_group_name" {
  value = azurerm_resource_group.resource_group_name.name
}

output "resource_group_id" {
  value = azurerm_resource_group.resource_group_name.id
}

