# Stack/ec2.tf

# ── App server ──────────────────────────────────────────────────────────────
module "app_ec2" {
  source = "../Modules/ec2"

  env              = var.env
  name             = "app"
  instance_type    = var.app_instance_type
  subnet_id        = module.networking.private_app_subnet_ids[0]
  sg_ids           = [module.security_groups.sg_app_id]
  root_volume_size    = var.app_root_volume_size
  user_data           = var.app_user_data
  key_name            = var.key_pair_name
  enable_iam_policies = var.enable_iam_policies
}

# ── CI/CD Runner ────────────────────────────────────────────────────────────
module "runner_ec2" {
  source = "../Modules/ec2"

  env              = var.env
  name             = "runner"
  instance_type    = var.runner_instance_type
  subnet_id        = module.networking.management_subnet_ids[0]
  sg_ids           = [module.security_groups.sg_runner_id]
  root_volume_size    = var.runner_root_volume_size
  key_name            = var.key_pair_name
  enable_iam_policies = var.enable_iam_policies
}
