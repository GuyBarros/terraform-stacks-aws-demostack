# The AWS provider is configured once. `var.region` differs per deployment, so
# each deployment (primary / secondary / tertiary) targets its own AWS region
# without needing provider aliases.

required_providers {
  aws = {
    source  = "hashicorp/aws"
    version = "~> 6.0"
  }
  random = {
    source  = "hashicorp/random"
    version = "~> 3.6"
  }
  tls = {
    source  = "hashicorp/tls"
    version = "~> 4.0"
  }
}

provider "aws" "this" {
  config {
    region = var.region

    assume_role_with_web_identity {
      role_arn           = var.role_arn
      web_identity_token = var.identity_token
    }

    default_tags {
      tags = {
        owner          = var.owner
        se-region      = var.se_region
        purpose        = var.purpose
        terraform      = "true"
        created-by     = var.created_by
        sleep-at-night = tostring(var.sleep_at_night)
        ttl            = var.TTL
      }
    }
  }
}

provider "random" "this" {}

provider "tls" "this" {}
