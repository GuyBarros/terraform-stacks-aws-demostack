# Input declarations for the stack. Values are set per deployment in
# deployments.tfdeploy.hcl.

# ---------------------------------------------------------------------------
# Deployment-level identity — set differently per deployment
# ---------------------------------------------------------------------------

variable "region" {
  type        = string
  description = "AWS region for this deployment (e.g. eu-west-2)."
}

variable "namespace" {
  type        = string
  description = "Unique namespace for this cluster (used in naming and join tags)."
}

# ---------------------------------------------------------------------------
# AWS authentication (OIDC workload identity)
# ---------------------------------------------------------------------------

variable "role_arn" {
  type        = string
  description = "ARN of the IAM role HCP Terraform assumes via workload identity."
}

variable "identity_token" {
  type        = string
  description = "OIDC identity token for AWS."
  ephemeral   = true
}

# ---------------------------------------------------------------------------
# SE organisation tags
# ---------------------------------------------------------------------------

variable "owner" {
  type        = string
  description = "IAM user responsible for lifecycle of cloud resources."
}

variable "se_region" {
  type        = string
  description = "Mandatory SE organisation region tag."
}

variable "purpose" {
  type        = string
  description = "Purpose tag applied to all resources."
}

variable "created_by" {
  type        = string
  description = "Tag identifying resources created programmatically."
  default     = "Terraform Stacks"
}

variable "sleep_at_night" {
  type        = bool
  description = "Reaper tag: allow shutdown at night."
  default     = true
}

variable "TTL" {
  type        = string
  description = "Hours until resource expiry. -1 is infinite."
  default     = "240"
}

# ---------------------------------------------------------------------------
# SSH / networking
# ---------------------------------------------------------------------------

variable "public_key" {
  type        = string
  description = "SSH public key for cluster access."
  sensitive   = true
}

variable "host_access_ip" {
  type        = list(string)
  description = "Allowed IPs for SSH ingress."
  default     = []
}

variable "vpc_cidr_block" {
  type        = string
  description = "VPC CIDR block."
  default     = "10.1.0.0/16"
}

variable "cidr_blocks" {
  type        = list(string)
  description = "Subnet CIDR blocks."
  default     = ["10.1.1.0/24", "10.1.2.0/24", "10.1.3.0/24"]
}

variable "zone_id" {
  type        = string
  description = "Route53 hosted zone ID."
  default     = ""
}

# ---------------------------------------------------------------------------
# Cluster sizing
# ---------------------------------------------------------------------------

variable "servers" {
  type        = string
  description = "Number of server nodes (Consul, Nomad, Vault)."
  default     = "3"
}

variable "workers" {
  type        = string
  description = "Number of Nomad worker nodes."
  default     = "3"
}

variable "instance_type_server" {
  type        = string
  description = "EC2 instance type for server nodes."
  default     = "t4g.xlarge"
}

variable "instance_type_worker" {
  type        = string
  description = "EC2 instance type for worker nodes."
  default     = "t4g.xlarge"
}

# ---------------------------------------------------------------------------
# HashiCorp product configuration
# ---------------------------------------------------------------------------

variable "enterprise" {
  type        = bool
  description = "Use enterprise binaries."
  default     = false
}

variable "vaultlicense" {
  type        = string
  description = "Vault Enterprise license."
  default     = ""
  sensitive   = true
}

variable "consullicense" {
  type        = string
  description = "Consul Enterprise license."
  default     = ""
  sensitive   = true
}

variable "nomadlicense" {
  type        = string
  description = "Nomad Enterprise license."
  default     = ""
  sensitive   = true
}

variable "fabio_url" {
  type        = string
  description = "Fabio load-balancer download URL."
  default     = "https://github.com/fabiolb/fabio/releases/download/v1.5.7/fabio-1.5.7-go1.9.2-linux_amd64"
}

variable "cni_version" {
  type        = string
  description = "CNI plugin version for Nomad."
  default     = "1.6.0"
}

variable "vault_addr" {
  type        = string
  description = "Vault cluster address. Required by the module (must start with http:// or https://)."
  default     = "https://127.0.0.1:8200"
}

variable "run_nomad_jobs" {
  type        = string
  description = "Run example Nomad jobs post-bootstrap (0 or 1)."
  default     = "0"
}

# ---------------------------------------------------------------------------
# F5 credentials (optional)
# ---------------------------------------------------------------------------

variable "f5_username" {
  type        = string
  description = "F5 admin username."
  default     = "admin"
}

variable "f5_password" {
  type        = string
  description = "F5 admin password."
  default     = "admin"
  sensitive   = true
}
