# Deployment definitions — one per cluster region.
# Each deployment runs the same stack with its own region, namespace, and
# CIDRs. Shared settings live in `locals`; secrets (SSH key, licenses, etc.)
# come from an HCP Terraform variable set via the `store` block.

# ---------------------------------------------------------------------------
# AWS authentication (OIDC workload identity)
# ---------------------------------------------------------------------------

identity_token "aws" {
  audience = ["aws.workload.identity"]
}

# Terraform-category variable set holding the secret / per-user values:
#   owner, public_key, zone_id, host_access_ip (HCL list),
#   enterprise (HCL bool), vaultlicense, consullicense, nomadlicense
store "varset" "hcp_credentials" {
  id       = "varset-onaF4oTg6YsQj69W"
  category = "terraform"
}

locals {
  # IAM role trusted by HCP Terraform's OIDC provider for this Stack.
  role_arn = "arn:aws:iam::<ACCOUNT_ID>:role/<STACKS_ROLE_NAME>"

  common = {
    role_arn = local.role_arn
    purpose  = "hashistack-demo"
    TTL      = "240"

    owner          = store.varset.hcp_credentials.owner
    public_key     = store.varset.hcp_credentials.public_key
    host_access_ip = store.varset.hcp_credentials.host_access_ip
    zone_id        = store.varset.hcp_credentials.zone_id

    servers              = "3"
    workers              = "3"
    instance_type_server = "t4g.xlarge"
    instance_type_worker = "t4g.xlarge"

    enterprise     = store.varset.hcp_credentials.enterprise
    vaultlicense   = store.varset.hcp_credentials.vaultlicense
    consullicense  = store.varset.hcp_credentials.consullicense
    nomadlicense   = store.varset.hcp_credentials.nomadlicense
    run_nomad_jobs = "1"
  }
}

# ---------------------------------------------------------------------------
# Deployment: primary — eu-west-2
# ---------------------------------------------------------------------------

deployment "primary" {
  inputs = merge(local.common, {
    identity_token = identity_token.aws.jwt
    region         = "eu-west-2"
    namespace      = "primarystack"
    se_region      = "EMEA"
    vpc_cidr_block = "10.1.0.0/16"
    cidr_blocks    = ["10.1.1.0/24", "10.1.2.0/24", "10.1.3.0/24"]
  })
}

# ---------------------------------------------------------------------------
# Deployment: secondary — eu-west-1
# ---------------------------------------------------------------------------

# deployment "secondary" {
#   inputs = merge(local.common, {
#     identity_token = identity_token.aws.jwt
#     region         = "eu-west-1"
#     namespace      = "secondarystack"
#     se_region      = "EMEA"
#     vpc_cidr_block = "10.2.0.0/16"
#     cidr_blocks    = ["10.2.1.0/24", "10.2.2.0/24", "10.2.3.0/24"]
#   })
# }

# ---------------------------------------------------------------------------
# Deployment: tertiary — ap-northeast-1
# ---------------------------------------------------------------------------

# deployment "tertiary" {
#   inputs = merge(local.common, {
#     identity_token = identity_token.aws.jwt
#     region         = "ap-northeast-1"
#     namespace      = "tertiarystack"
#     se_region      = "APAC"
#     vpc_cidr_block = "10.3.0.0/16"
#     cidr_blocks    = ["10.3.1.0/24", "10.3.2.0/24", "10.3.3.0/24"]
#   })
# }
