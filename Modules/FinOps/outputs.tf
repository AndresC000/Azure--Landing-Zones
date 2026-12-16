
output "suscription_budget_id" {
  value = azurerm_consumption_budget_subscription.finops_subscription.id
}

output "subscription_budget_name" {
  value = azurerm_consumption_budget_subscription.finops_subscription.name
}

output "management_budget_id" {
  value = azurerm_consumption_budget_management_group.finops_management_group.id
}

output "management_budget_name" {
  value = azurerm_consumption_budget_management_group.finops_management_group.name
}

output "resource_group_budget_id" {
  value = azurerm_consumption_budget_resource_group.finops_rg.id
}

output "resource_group_budget_name" {
  value = azurerm_consumption_budget_management_group.finops_management_group.name
}



