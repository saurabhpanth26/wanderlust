# Stack/RDS.tf

module "rds" {
  source = "../Modules/rds"

  env                 = var.env
  vpc_id              = module.networking.vpc_id
  subnet_ids          = module.networking.private_data_subnet_ids
  sg_ids              = [module.security_groups.sg_rds_id]
  identifier          = var.db_identifier
  db_name             = var.db_name
  instance_class      = var.db_instance_class
  allocated_storage   = var.db_allocated_storage
  multi_az            = var.db_multi_az
  deletion_protection = var.db_deletion_protection
  skip_final_snapshot = var.db_skip_final_snapshot
}
