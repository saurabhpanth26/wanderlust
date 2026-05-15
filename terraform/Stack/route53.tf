# Stack/route53.tf

module "route53" {
  source = "../Modules/route53"

  env          = var.env
  domain_name  = var.domain_name
  private_zone = var.route53_private_zone
  vpc_id       = null

  alb_dns_name = ""
  alb_zone_id  = ""
  record_names = var.route53_record_names
}
