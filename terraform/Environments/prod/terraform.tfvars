aws_profile = "wanderlust-prod"
aws_region  = "ap-south-1"
env         = "prod"
app_name    = "wanderlust"

# Run: aws sts get-caller-identity --profile wanderlust-prod → fill in YOUR_ACCOUNT_ID below
state_bucket_name     = "wanderlust-prod-tfstate-YOUR_ACCOUNT_ID"
artifacts_bucket_name = "wanderlust-prod-artifacts-YOUR_ACCOUNT_ID"

# ── Networking ──────────────────────────────────────────────────────────────
vpc_cidr = "10.20.0.0/16"
azs      = ["ap-south-1a", "ap-south-1b"]

public_subnets       = ["10.20.1.0/24", "10.20.2.0/24"]
private_app_subnets  = ["10.20.11.0/24", "10.20.12.0/24"]
private_data_subnets = ["10.20.21.0/24", "10.20.22.0/24"]
management_subnets   = ["10.20.31.0/24", "10.20.32.0/24"]

enable_nat_gateway = true
single_nat_gateway = false   # one NAT per AZ for HA in prod

# ── EC2 — App ───────────────────────────────────────────────────────────────
app_instance_type    = "t3.medium"
app_root_volume_size = 30
key_pair_name        = "wanderlust-prod"   # must already exist in AWS

# ── EC2 — Runner ────────────────────────────────────────────────────────────
runner_instance_type    = "t3.small"
runner_root_volume_size = 20

# ── ALB ─────────────────────────────────────────────────────────────────────
app_port          = 3000
health_check_path = "/health"
enable_https      = true
# Fill in the ACM certificate ARN for your domain before applying
certificate_arn   = "arn:aws:acm:ap-south-1:YOUR_ACCOUNT_ID:certificate/YOUR_CERT_ID"

# ── RDS (MySQL) ─────────────────────────────────────────────────────────────
db_identifier          = "wanderlust-prod-mysql"
db_name                = "wanderlust"
db_instance_class      = "db.t3.small"
db_allocated_storage   = 50
db_multi_az            = true
db_deletion_protection = true
db_skip_final_snapshot = false

# ── Redis (ElastiCache) ──────────────────────────────────────────────────────
redis_node_type = "cache.t3.small"
redis_num_nodes = 1

# ── Route 53 ─────────────────────────────────────────────────────────────────
domain_name          = "wanderlust.example.com"   # replace with your actual domain
route53_private_zone = false
route53_record_names = ["", "www"]
