output "tags" {
  value = local.tags
}

output "policy_assignment_id" {
  value = azurerm_subscription_policy_assignment.environment_tag_assignment.id
}

output "policy_id" {
  value = azurerm_policy_definition.require_environment_tag.id
}