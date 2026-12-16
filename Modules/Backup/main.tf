resource "azurerm_recovery_services_vault" "recovery_services" {
  name = var.resource_group_name
  resource_group_name = var.resource_group_name
  location = var.location
  sku = "Standard"
}


resource "azurerm_backup_policy_vm" "bckp_policy__vm" {
  name                = var.backup_policy_vm_name
  resource_group_name = var.resource_group_name
  recovery_vault_name = azurerm_recovery_services_vault.recovery_services.name

  timezone = "UTC"

  backup {
    frequency = "Daily"
    time      = "23:00"
  }

  retention_daily {
    count = 10
  }

  retention_weekly {
    count    = 42
    weekdays = ["Sunday", "Wednesday", "Friday", "Saturday"]
  }

  retention_monthly {
    count    = 7
    weekdays = ["Sunday", "Wednesday"]
    weeks    = ["First", "Last"]
  }

  retention_yearly {
    count    = 77
    weekdays = ["Sunday"]
    weeks    = ["Last"]
    months   = ["January"]
  }
}   


