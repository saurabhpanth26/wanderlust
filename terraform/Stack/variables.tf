# Stack/variables.tf — all inputs consumed by the stack modules

# ── Common ──────────────────────────────────────────────────────────────────
variable "env"      { type = string }
variable "region"   { type = string }
variable "app_name" {
  type    = string
  default = "wanderlust"
}

# ── Networking ──────────────────────────────────────────────────────────────
variable "vpc_cidr"             { type = string }
variable "azs"                  { type = list(string) }
variable "public_subnets"       { type = list(string) }
variable "private_app_subnets"  { type = list(string) }
variable "private_data_subnets" { type = list(string) }
variable "management_subnets"   { type = list(string) }
variable "enable_nat_gateway" {
  type    = bool
  default = true
}
variable "single_nat_gateway" {
  type    = bool
  default = false
}
variable "enable_flow_logs" {
  type    = bool
  default = true
}

# ── EC2 — App server ────────────────────────────────────────────────────────
variable "enable_iam_policies" {
  type    = bool
  default = true
}
variable "app_instance_type" {
  type    = string
  default = "t3.small"
}
variable "app_root_volume_size" {
  type    = number
  default = 20
}
variable "app_user_data" {
  type    = string
  default = ""
}
variable "key_pair_name" {
  type    = string
  default = null
}

# ── EC2 — CI/CD Runner ──────────────────────────────────────────────────────
variable "runner_instance_type" {
  type    = string
  default = "t3.small"
}
variable "runner_root_volume_size" {
  type    = number
  default = 20
}

# ── ALB ─────────────────────────────────────────────────────────────────────
variable "app_port" {
  type    = number
  default = 3000
}
variable "health_check_path" {
  type    = string
  default = "/health"
}
variable "enable_https" {
  type    = bool
  default = false
}

# ── RDS (MySQL) ─────────────────────────────────────────────────────────────
variable "db_identifier"        { type = string }
variable "db_name"              { type = string }
variable "db_instance_class" {
  type    = string
  default = "db.t3.micro"
}
variable "db_allocated_storage" {
  type    = number
  default = 20
}
variable "db_multi_az" {
  type    = bool
  default = false
}
variable "db_deletion_protection" {
  type    = bool
  default = false
}
variable "db_skip_final_snapshot" {
  type    = bool
  default = true
}

# ── Redis (ElastiCache) ─────────────────────────────────────────────────────
variable "redis_node_type" {
  type    = string
  default = "cache.t3.micro"
}
variable "redis_num_nodes" {
  type    = number
  default = 1
}

# ── S3 ──────────────────────────────────────────────────────────────────────
variable "artifacts_bucket_name" { type = string }

# ── SSM Parameters ──────────────────────────────────────────────────────────
variable "ssm_parameters" {
  type    = map(object({ value = string, type = string }))
  default = {}
}

# ── Route 53 ─────────────────────────────────────────────────────────────────
variable "domain_name"          { type = string }
variable "route53_private_zone" {
  type    = bool
  default = false
}
variable "route53_record_names" {
  type    = list(string)
  default = ["", "www"]
}
