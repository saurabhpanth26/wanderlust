# Stack/acm.tf

module "acm" {
  source = "../Modules/acm"

  env         = var.env
  domain_name = var.domain_name
  zone_id     = module.route53.zone_id
}
