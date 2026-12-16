variable "subscription_id" {
  description = "The subscription ID for the Azure account."
  type        = string
}

variable "subscription_budget_name" {
  description = "The name of the budget to be created."
  type        = string
}

variable "subscription_budget_amount" {
  description = "The amount for the budget."
  type        = number
}

variable "contact_email" {
  description = "The email address to receive budget notifications."
  type        = string
}


###Resource Group
variable "resource_group_id" {
  type = string
}

variable "value_rg" {
  type = list(string)
}

variable "rg_budget_name" {
  type = string
}

variable "rg_budget_amount" {
  type = string
}

variable "resource_type" {
  type = string
  
}


###Management

variable "management_id" {
  type = string
}

variable "management_budget_name" {
  type = string
}

variable "managemenet_budget_amount" {
  type = string
}
