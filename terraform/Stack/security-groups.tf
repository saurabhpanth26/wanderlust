# Stack/security-groups.tf

module "security_groups" {
  source = "../Modules/security-groups"

  env    = var.env
  vpc_id = module.networking.vpc_id
}
