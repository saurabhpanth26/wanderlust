# Stack/alb.tf

module "alb" {
  source = "../Modules/alb"

  env                = var.env
  vpc_id             = module.networking.vpc_id
  subnet_ids         = module.networking.public_subnet_ids
  sg_ids             = [module.security_groups.sg_alb_id]
  target_instance_id = module.app_ec2.instance_id
  app_port           = var.app_port
  health_check_path  = var.health_check_path
  enable_https       = var.enable_https
  certificate_arn    = module.acm.certificate_arn
}
