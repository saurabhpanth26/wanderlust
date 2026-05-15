# Stack/output.tf

# ── Networking ──────────────────────────────────────────────────────────────
output "vpc_id"                  { value = module.networking.vpc_id }
output "vpc_cidr"                { value = module.networking.vpc_cidr }
output "public_subnet_ids"       { value = module.networking.public_subnet_ids }
output "private_app_subnet_ids"  { value = module.networking.private_app_subnet_ids }
output "private_data_subnet_ids" { value = module.networking.private_data_subnet_ids }
output "management_subnet_ids"   { value = module.networking.management_subnet_ids }

# ── Security Groups ─────────────────────────────────────────────────────────
output "sg_alb_id"    { value = module.security_groups.sg_alb_id }
output "sg_app_id"    { value = module.security_groups.sg_app_id }
output "sg_runner_id" { value = module.security_groups.sg_runner_id }
output "sg_redis_id"  { value = module.security_groups.sg_redis_id }
output "sg_rds_id"    { value = module.security_groups.sg_rds_id }

# ── EC2 ─────────────────────────────────────────────────────────────────────
output "app_instance_id"    { value = module.app_ec2.instance_id }
output "app_private_ip"     { value = module.app_ec2.private_ip }
output "runner_instance_id" { value = module.runner_ec2.instance_id }
output "runner_private_ip"  { value = module.runner_ec2.private_ip }

# ── ALB ─────────────────────────────────────────────────────────────────────
output "alb_dns_name"     { value = module.alb.alb_dns_name }
output "alb_arn"          { value = module.alb.alb_arn }
output "target_group_arn" { value = module.alb.target_group_arn }

# ── RDS ─────────────────────────────────────────────────────────────────────
output "db_endpoint"   { value = module.rds.db_endpoint }
output "db_name"       { value = module.rds.db_name }
output "db_port"       { value = module.rds.db_port }
output "db_secret_arn" { value = module.rds.db_secret_arn }

# ── Redis ────────────────────────────────────────────────────────────────────
output "redis_primary_endpoint" { value = aws_elasticache_replication_group.redis.primary_endpoint_address }
output "redis_port"             { value = aws_elasticache_replication_group.redis.port }

# ── S3 ──────────────────────────────────────────────────────────────────────
output "artifacts_bucket_name" { value = module.s3_artifacts.bucket_name }
output "artifacts_bucket_arn"  { value = module.s3_artifacts.bucket_arn }

# ── SSM ─────────────────────────────────────────────────────────────────────
output "ssm_parameter_names" { value = module.ssm.parameter_names }

# ── Route 53 ─────────────────────────────────────────────────────────────────
output "zone_id"      { value = module.route53.zone_id }
output "zone_arn"     { value = module.route53.zone_arn }
output "name_servers" { value = module.route53.name_servers }

# ── Account / Region (useful for cross-module references) ───────────────────
output "aws_account_id" { value = data.aws_caller_identity.current.account_id }
output "aws_region"     { value = data.aws_region.current.name }
