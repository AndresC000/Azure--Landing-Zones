resource "azurerm_consumption_budget_subscription" "finops_subscription" {
  name                = var.subscription_budget_name
  subscription_id     = "/subscriptions/${var.subscription_id}"
  amount              = var.subscription_budget_amount
  time_grain          = "Monthly"

  time_period {
    start_date = "2022-06-01T00:00:00Z"
    end_date   = "2022-07-01T00:00:00Z"
  }

    notification {
        enabled = true
        operator = "GreaterThanOrEqualTo"
        threshold = 80
        contact_emails = [var.contact_email]
    }

    notification {
        enabled = true
        operator = "GreaterThanOrEqualTo"
        threshold = 100
        contact_emails = [var.contact_email]
    }
 
}


resource "azurerm_consumption_budget_management_group" "finops_management_group" {
  name = var.management_budget_name
  management_group_id = var.management_id
  amount = var.managemenet_budget_amount
  time_grain = "Monthly"
  time_period {
     start_date = "2022-06-01T00:00:00Z"
    end_date   = "2022-07-01T00:00:00Z"
  }
  
  filter {
    dimension {
      name = "finops_management_group"
      values = var.value_rg
    }
  }

  notification {
    enabled = true
    threshold = 80
    operator = "GreaterThanOrEqualTo"
    contact_emails = [var.contact_email]
  }

  notification {
    enabled = true
    threshold = 100
    operator = "GreaterThanOrEqualTo"
    contact_emails = [ var.contact_email ]
  }
}



resource "azurerm_consumption_budget_resource_group" "finops_rg" {
  name = var.rg_budget_name
  resource_group_id = var.resource_group_id
  amount = 1000
  time_grain = "Monthly"

  time_period {
      start_date = "2022-06-01T00:00:00Z"
    end_date   = "2022-07-01T00:00:00Z"
  }

  filter {
    dimension {
      name = "ResourceType"
      values = [ var.resource_type ]
    }
  }

  notification {
    enabled = true
    threshold = 80
    operator = "GreaterThanOrEqualTo"
    contact_emails = [var.contact_email]
  }

  notification {
    enabled = true
    threshold = 100
    operator = "GreaterThanOrEqualTo"
    contact_emails = [ var.contact_email ]
  }
}


