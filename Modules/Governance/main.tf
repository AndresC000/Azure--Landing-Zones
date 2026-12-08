resource "azurerm_policy_definition" "require_environment_tag" {
  name         = "require-environment-tag"
  policy_type  = "Custom"
  mode         = "Indexed"
  display_name = "Require Environment Tag"
  
  policy_rule = jsonencode({
    "if": {
      "field": "tags['Environment']",
      "exists": false
    },
    "then": {
      "effect": var.environment_tag_effect
    }
  })
}


resource "azurerm_subscription_policy_assignment" "environment_tag_assignment" {
  name                 = "require-environment-tag-assignment"
  subscription_id      = "/subscriptions/${var.subscription_id}"
  policy_definition_id = azurerm_policy_definition.require_environment_tag.id
  display_name         = "Require Environment Tag Assignment"
  description          = "This policy assignment ensures that all resources have the 'Environment' tag."
}

