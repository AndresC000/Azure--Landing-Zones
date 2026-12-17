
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


resource "azurerm_policy_definition" "location_create_resource" {
  name = var.policy_definition_name
  policy_type = "Custom"
  mode = "All"
  display_name = "Policy location create resource"

  policy_rule = jsonencode({
    "if": {
        "not": {
          "field" : "location"
          "notIn"  : var.allow_locations
        }
    },
    "then": {
      "effect": "Deny"
    }
  }) 
}

resource "azurerm_subscription_policy_remediation" "locations" {
  name =  var.policy_remediation_name
  subscription_id =   "/subscriptions/${var.subscription_id}"
  policy_assignment_id = azurerm_policy_definition.location_create_resource.id
}


resource "azurerm_subscription_policy_assignment" "environment_tag_assignment" {
  name                 = "require-environment-tag-assignment"
  subscription_id      = "/subscriptions/${var.subscription_id}"
  policy_definition_id = azurerm_policy_definition.require_environment_tag.id
  display_name         = "Require Environment Tag Assignment"
  description          = "This policy assignment ensures that all resources have the 'Environment' tag."
}

resource "azurerm_subscription_policy_assignment" "advance_assignment" {
  count = var.enable_advance_governance ? 1 : 0
  name = var.policy_assigment_2_name
  subscription_id = "/subscriptions/${var.subscription_id}"
  policy_definition_id = azurerm_policy_set_definition.set_policy.id
  display_name =  "Advanced Governance Assignment"
}


resource "azurerm_policy_set_definition" "set_policy" {
  name = var.set_policy_name
  policy_type = "Custom"
  display_name = "Governance Policy Definition"
 
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.require_environment_tag.id
  }

  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.location_create_resource.id
  }
}