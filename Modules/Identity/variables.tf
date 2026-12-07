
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

### RBAC Avanzado
variable "owner_scope" {
  description = "Scope for owner RBAC assignment"
  type = string
  default = null
}

variable "contributors_scope" {
  description = "Scope for contributors RBAC assignment"
  type = string
  default = null
}

variable "readers_scope" {
  description = "Scope for reader RBAC assignment"
  type = string
  default = null
}


