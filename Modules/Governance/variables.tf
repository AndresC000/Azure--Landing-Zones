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

variable "environment_tag_effect" {
  description = "Effect of the Environment tag policy"
  type = string
  default = "audit"
}


##set policy

variable "set_policy_name" {
  type = string  
}


##policy Reference

variable "policy_definition_name" {
  type = string
}
##Policy Remediation
variable "policy_remediation_name" {
  type = string
}

##Allow locations

variable "allow_locations" {
  type = list(string)
  default = [ ]
  
}

##policy reference 
variable "policy_assigment_2_name" {
  type = string
}

variable "enable_advance_governance" {
  type = bool
  default = false
}

 