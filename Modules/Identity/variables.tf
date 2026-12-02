variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
}

variable "subscription_id" {
  description = "The subscription ID"
  type        = string
}

variable "lz_owner_display_name" {
  description = "The display name for the LZ Owner group"
  type        = string
}

variable "lz_contributors_display_name" {
  description = "The display name for the LZ Contributors group"
  type        = string
}

variable "lz_readers_display_name" {
  description = "The display name for the LZ Readers group"
  type        = string
}

variable "lz_owner_role_name" {
  description = "The name of the LZ Owner role"
  type        = string
}
variable "lz_contributors_role_name" {
  description = "The name of the LZ Contributors role"
  type        = string
}
variable "lz_readers_role_name" {
  description = "The name of the LZ Readers role"
  type        = string
}