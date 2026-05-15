locals {
  aws_profile       = "wanderlust-dev"
  aws_region        = "us-east-1"
  env               = "dev"
  app_name          = "wanderlust"
  state_bucket_name = "wanderlust-dev-tfstate-381492003830"
}

# ── Source the shared Stack ──────────────────────────────────────────────────
terraform {
  source = "../..//Stack"

  extra_arguments "var_files" {
    commands = get_terraform_commands_that_need_vars()
    required_var_files = [
      "${get_terragrunt_dir()}/terraform.tfvars"
    ]
  }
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
      region  = "${local.aws_region}"
      profile = "${local.aws_profile}"

      default_tags {
        tags = {
          Project     = "${local.app_name}"
          Environment = "${local.env}"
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
    bucket       = local.state_bucket_name
    key          = "${local.env}/terraform.tfstate"
    region       = local.aws_region
    profile      = local.aws_profile
    use_lockfile = true
    encrypt      = true
  }
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
}
