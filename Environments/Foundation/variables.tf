variable "subscription_id" {
  type = string
}

variable "create_management_group" {
  type    = bool
  default = true
}



variable "management_group_name" {
  type = string
}


variable "location" {
  type = string
}

variable "company" {
  type = string
}

variable "environment" {
  type = string
}

variable "landing_zone" {
  type = string
}

variable "owner" {
  type = string
}

variable "business_unit" {
  type = string
}

variable "cost_center" {
  type = string
}

####### 

variable "lz_owner_display_name" {
  type = string
}

variable "lz_contributors_display_name" {
  type = string
}

variable "lz_readers_display_name" {
  type = string
}

variable "lz_owner_role_name" {
  type = string
}

variable "lz_contributors_role_name" {
  type = string
}

variable "lz_readers_role_name" {
  type = string
}

####


variable "action_group_name" {
  type = string
}

variable "action_group_short_name" {
  type = string
}

variable "email_receiver_name" {
  type = string
}

variable "email_address" {
  type = string
}

####

variable "budget_amount" {
  type = string
}

variable "start_date" {
  type = string
}

variable "end_date" {
  type = string
}

variable "enable_purge_protection" {
  type    = bool
  default = true
}
variable "enable_key_vault_lock" {
  type    = bool
  default = true
}
variable "enable_defender" {
  type    = bool
  default = false
}

variable "enable_identity" {
  type = bool
  default = true
}

variable "enable_governance" {
  type = bool
  default = true
}