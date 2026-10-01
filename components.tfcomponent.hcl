# Component definitions. Every deployment runs these same components with its
# own region, namespace, and networking.
#
#   keys       — gossip keys, ACL token, and join tag (random resources)
#   hashistack — VPC, EC2, Consul, Vault, Nomad, Boundary, and load balancers

component "keys" {
  source = "./modules/keys"

  providers = {
    random = provider.random.this
  }
}

component "hashistack" {
  source = "./modules/hashistack"

  inputs = {
    # Cluster identity
    region             = var.region
    namespace          = var.namespace
    primary_datacenter = var.namespace

    # Secrets from the keys component
    consul_join_tag_value = "${var.namespace}-${component.keys.consul_join_tag_hex}"
    consul_gossip_key     = component.keys.consul_gossip_key
    consul_master_token   = component.keys.consul_master_token
    nomad_gossip_key      = component.keys.nomad_gossip_key

    # Ownership & tagging
    owner            = var.owner
    "created-by"     = var.created_by
    "sleep-at-night" = var.sleep_at_night
    TTL              = var.TTL

    # SSH & networking
    public_key     = var.public_key
    host_access_ip = var.host_access_ip
    vpc_cidr_block = var.vpc_cidr_block
    cidr_blocks    = var.cidr_blocks
    zone_id        = var.zone_id

    # Sizing
    servers              = var.servers
    workers              = var.workers
    instance_type_server = var.instance_type_server
    instance_type_worker = var.instance_type_worker

    # HashiCorp products
    enterprise     = var.enterprise
    vaultlicense   = var.vaultlicense
    consullicense  = var.consullicense
    nomadlicense   = var.nomadlicense
    fabio_url      = var.fabio_url
    cni_version    = var.cni_version
    run_nomad_jobs = var.run_nomad_jobs
    vault_addr     = var.vault_addr

    # F5
    f5_username = var.f5_username
    f5_password = var.f5_password
  }

  providers = {
    aws    = provider.aws.this
    random = provider.random.this
    tls    = provider.tls.this
  }
}
