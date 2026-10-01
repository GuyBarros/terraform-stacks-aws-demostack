# Generates the shared secrets for a single cluster deployment. Kept as its own
# component so the values stay stable across runs and are visible as a
# dependency of the hashistack component.

terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

# Consul gossip encryption key
resource "random_id" "consul_gossip_key" {
  byte_length = 16
}

# Consul initial management token (Consul ACL tokens must be UUIDs)
resource "random_uuid" "consul_master_token" {}

# Consul / Vault cloud auto-join tag suffix
resource "random_id" "consul_join_tag_value" {
  byte_length = 16
}

# Nomad gossip encryption key
resource "random_id" "nomad_gossip_key" {
  byte_length = 16
}
