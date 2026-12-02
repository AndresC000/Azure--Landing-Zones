variable "subscription_id" {
  description = "The subscription ID for the deployment"
  type        = string
}

variable "environment" {
  description = "The environment for the deployment (e.g., dev, staging, prod)"
  type        = string
}

variable "owner" {
  description = "The owner of the deployment"
  type        = string
}

variable "business_unit" {
  description = "The business unit associated with the deployment"
  type        = string
}

variable "cost_center" {
  description = "The cost center associated with the deployment"
  type        = string
}

 