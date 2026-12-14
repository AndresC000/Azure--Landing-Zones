variable "resource_group_name" {
    description = "The name of the resource group in which to create the resources."
    type        = string
}

variable "location" {
    description = "The Azure region in which to create the resources."
    type        = string
}

variable "log_analytics_name" {
    description = "The name of the Azure Log Analytics workspace."
    type        = string
}


variable "retention_in_days"{
    description = "Retention period for Log Analitycs Workspace"
    type = number
    default = 30
}