variable "subscription_id" {
  description = "The subscription ID for the Azure account."
  type        = string
}

variable "budget_name" {
  description = "The name of the budget to be created."
  type        = string
}

variable "budget_amount" {
  description = "The amount for the budget."
  type        = number
}

variable "contact_email" {
  description = "The email address to receive budget notifications."
  type        = string
}

variable "start_date" {
  description = "The start date for the budget period in YYYY-MM-DD format."
  type        = string
}
variable "end_date" {
  description = "The end date for the budget period in YYYY-MM-DD format."
  type        = string
}