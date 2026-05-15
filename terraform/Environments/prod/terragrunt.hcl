locals {
  vars = read_tfvars_file("${get_terragrunt_dir()}/terraform.tfvars")
}

# ── Source the shared Stack ──────────────────────────────────────────────────
terraform {
  source = "../../Stack"
}

# ── Provider ─────────────────────────────────────────────────────────────────
generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite"
  contents  = <<-EOF
    terraform {
      required_version = ">= 1.10.0"
      required_providers {
        aws = { source = "hashicorp/aws", version = "~> 5.0" }
      }
    }

    provider "aws" {
      region  = "${local.vars.aws_region}"
      profile = "${local.vars.aws_profile}"

      default_tags {
        tags = {
          Project     = "${local.vars.app_name}"
          Environment = "${local.vars.env}"
          ManagedBy   = "Terragrunt"
        }
      }
    }
  EOF
}

# ── Remote state ─────────────────────────────────────────────────────────────
remote_state {
  backend = "s3"
  config = {
    bucket       = local.vars.state_bucket_name
    key          = "${local.vars.env}/terraform.tfstate"
    region       = local.vars.aws_region
    profile      = local.vars.aws_profile
    use_lockfile = true
    encrypt      = true
  }
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
}

# ── Inputs ────────────────────────────────────────────────────────────────────
inputs = {
  env      = local.vars.env
  region   = local.vars.aws_region
  app_name = local.vars.app_name

  # Networking
  vpc_cidr             = local.vars.vpc_cidr
  azs                  = local.vars.azs
  public_subnets       = local.vars.public_subnets
  private_app_subnets  = local.vars.private_app_subnets
  private_data_subnets = local.vars.private_data_subnets
  management_subnets   = local.vars.management_subnets
  enable_nat_gateway   = local.vars.enable_nat_gateway
  single_nat_gateway   = local.vars.single_nat_gateway

  # EC2
  app_instance_type       = local.vars.app_instance_type
  app_root_volume_size    = local.vars.app_root_volume_size
  runner_instance_type    = local.vars.runner_instance_type
  runner_root_volume_size = local.vars.runner_root_volume_size
  key_pair_name           = local.vars.key_pair_name

  # ALB
  app_port          = local.vars.app_port
  health_check_path = local.vars.health_check_path
  enable_https      = local.vars.enable_https
  certificate_arn   = local.vars.certificate_arn

  # RDS
  db_identifier          = local.vars.db_identifier
  db_name                = local.vars.db_name
  db_instance_class      = local.vars.db_instance_class
  db_allocated_storage   = local.vars.db_allocated_storage
  db_multi_az            = local.vars.db_multi_az
  db_deletion_protection = local.vars.db_deletion_protection
  db_skip_final_snapshot = local.vars.db_skip_final_snapshot

  # Redis
  redis_node_type = local.vars.redis_node_type
  redis_num_nodes = local.vars.redis_num_nodes

  # S3
  artifacts_bucket_name = local.vars.artifacts_bucket_name

  # Route 53
  domain_name          = local.vars.domain_name
  route53_private_zone = local.vars.route53_private_zone
  route53_record_names = local.vars.route53_record_names
}
