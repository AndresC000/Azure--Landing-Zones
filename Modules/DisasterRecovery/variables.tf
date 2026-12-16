## regiones

variable "resource_group_primary" {
  type = string
}

variable "resource_group_secondary" {
  type = string
}


##Site recovery fabric
variable "recovery_vault_id_name" {
  type = string
}
    ##primary
variable "primary_site_recovery_name"{
    type = string
}

variable "primary_recovery_vault_name"{
  type = string
}
variable "primary_location"{
  type = string
}
    ##secondary
variable "secondary_site_recovery_name"{
    type = string
}

variable "secondary_recovery_vault_name"{
  type = string
}
variable "secondary_location"{
  type = string
}


##Site Recovery protection container

variable "container_protection_recovery_name" {
  type = string
}
variable "recovery_fabric_name" {
  type = string
}

##Site recovery replication policy

variable "replication_policy_name" {
  type = string
}

## Recovery protection container mapping

variable "container_mapping_name" {
  type = string
}

variable "recovery_source_protection_container_name" {
  type = string
}

variable "recovery_target_protection_container_id" {
    type = string
  
}