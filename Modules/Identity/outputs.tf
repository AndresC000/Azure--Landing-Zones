output "lz_admins_group_id" {
  value = azuread_group.lz_admins_display_name.id
}

output "lz_contributors_group_id" {
  value = azuread_group.lz_contributors_display_name.id
}

output "lz_readers_group_id" {
  value = azuread_group.lz_readers_display_name.id
}