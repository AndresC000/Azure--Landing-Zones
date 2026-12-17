output "subscription_id" {
  value = data.azurerm_subscription.current.subscription_id
}

output "management_group_id" {
  value = var.create_management_group ? azurerm_management_group.management_group_name[0].id : null
}

####1
output "resource_group_name" {
  value = azurerm_resource_group.resource_group_name.name
}

output "resource_group_id" {
  value = azurerm_resource_group.resource_group_name.id
}

output "resource_group_location" {
  value = azurerm_resource_group.resource_group_name.location
}

####2
output "second_resource_group_name" {
  value = var.secondary_region != null ? azurerm_resource_group.resource_group_secondary_region[0].name : null 
}

output "second_resource_group_id" {
  value = var.secondary_region != null ? azurerm_resource_group.resource_group_secondary_region[0].id : null 
}

output "second_resource_group_location" {
  value = var.secondary_region != null ? azurerm_resource_group.resource_group_secondary_region[0].location : null
}


#####3
output "third_resource_group_name" {
  value = var.third_region != null ? azurerm_resource_group.resource_group_third_region[0].name : null
}

output "third_resource_group_id" {
  value = var.third_region != null ? azurerm_resource_group.resource_group_third_region[0].id : null
}

output "third_resource_group_location" {
  value = var.third_region != null ? azurerm_resource_group.resource_group_third_region[0].location : null  
}
