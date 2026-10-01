# Stack outputs, surfaced per deployment in HCP Terraform.

output "consul_ui" {
  description = "Consul UI URL."
  type        = string
  value       = component.hashistack.consul_ui
}

output "nomad_ui" {
  description = "Nomad UI URL."
  type        = string
  value       = component.hashistack.nomad_ui
}

output "vault_ui" {
  description = "Vault UI URL."
  type        = string
  value       = component.hashistack.vault_ui
}

output "boundary_ui" {
  description = "Boundary UI URL."
  type        = string
  value       = component.hashistack.boundary_ui
}

output "fabio_lb" {
  description = "Fabio load balancer endpoint."
  type        = string
  value       = component.hashistack.fabio_lb
}

output "traefik_lb" {
  description = "Traefik load balancer endpoint."
  type        = string
  value       = component.hashistack.traefik_lb
}

output "servers" {
  description = "Server node FQDNs."
  type        = list(string)
  value       = component.hashistack.servers
}

output "workers" {
  description = "Worker node FQDNs."
  type        = list(string)
  value       = component.hashistack.workers
}

output "consul_master_token" {
  description = "Consul initial management token."
  type        = string
  value       = component.hashistack.consul_master_token
  sensitive   = true
}

output "vault_root_token" {
  description = "Vault root token."
  type        = string
  value       = component.hashistack.vault_root_token
  sensitive   = true
}

output "nomad_master_token" {
  description = "How to retrieve the Nomad bootstrap token (generated at runtime)."
  type        = string
  value       = component.hashistack.nomad_master_token
}
