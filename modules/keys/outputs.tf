output "consul_gossip_key" {
  description = "Base64-encoded Consul gossip encryption key."
  value       = random_id.consul_gossip_key.b64_std
  sensitive   = true
}

output "consul_master_token" {
  description = "Consul initial management token."
  value       = random_uuid.consul_master_token.result
  sensitive   = true
}

output "consul_join_tag_hex" {
  description = "Hex suffix for constructing the Consul join tag."
  value       = random_id.consul_join_tag_value.hex
}

output "nomad_gossip_key" {
  description = "Base64-encoded Nomad gossip encryption key."
  value       = random_id.nomad_gossip_key.b64_std
  sensitive   = true
}
