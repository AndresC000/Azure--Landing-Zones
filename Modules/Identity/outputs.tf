output "lz_owner_group_id" {
  value = azuread_group.lz_owner.id
}

output "lz_contributors_group_id" {
  value = azuread_group.lz_contributors.id
}

output "lz_readers_group_id" {
  value = azuread_group.lz_readers.id
}