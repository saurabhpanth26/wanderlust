region   = "us-east-1"
env      = "dev"
app_name = "wanderlust"

artifacts_bucket_name = "wanderlust-dev-artifacts-381492003830"

# ── Networking ──────────────────────────────────────────────────────────────
vpc_cidr = "10.10.0.0/16"
azs      = ["us-east-1a", "us-east-1b"]

public_subnets       = ["10.10.1.0/24", "10.10.2.0/24"]
private_app_subnets  = ["10.10.11.0/24", "10.10.12.0/24"]
private_data_subnets = ["10.10.21.0/24", "10.10.22.0/24"]
management_subnets   = ["10.10.31.0/24", "10.10.32.0/24"]

enable_nat_gateway = true
single_nat_gateway = true   # single NAT saves cost in dev
enable_flow_logs   = false  # requires logs:DeleteLogGroup + iam:PutRolePolicy
enable_iam_policies = false # requires iam:PutRolePolicy

# ── EC2 — App ───────────────────────────────────────────────────────────────
app_instance_type    = "t3.small"
app_root_volume_size = 20
key_pair_name        = "wanderlust-dev"   # must already exist in AWS

# ── EC2 — Runner ────────────────────────────────────────────────────────────
runner_instance_type    = "t3.small"
runner_root_volume_size = 20

# ── ALB ─────────────────────────────────────────────────────────────────────
app_port          = 3000
health_check_path = "/health"
enable_https = true

# ── RDS (MySQL) ─────────────────────────────────────────────────────────────
db_identifier          = "wanderlust-dev-mysql"
db_name                = "wanderlust"
db_instance_class      = "db.t3.micro"
db_allocated_storage   = 20
db_multi_az            = false
db_deletion_protection = false
db_skip_final_snapshot = true

# ── Redis (ElastiCache) ──────────────────────────────────────────────────────
redis_node_type = "cache.t3.micro"
redis_num_nodes = 1

# ── Route 53 ─────────────────────────────────────────────────────────────────
domain_name          = "dev.saurabh-devops.in"   # replace with your actual domain
route53_private_zone = false
route53_record_names = ["", "www"]
