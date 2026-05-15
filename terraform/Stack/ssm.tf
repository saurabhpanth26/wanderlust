# Stack/ssm.tf

module "ssm" {
  source = "../Modules/ssm"

  env        = var.env
  app_name   = var.app_name
  parameters = var.ssm_parameters
}
