# Stack/s3.tf

module "s3_artifacts" {
  source = "../Modules/s3"

  env         = var.env
  bucket_name = var.artifacts_bucket_name
  versioning  = true

  lifecycle_rules = [
    {
      id                                 = "expire-old-artifacts"
      enabled                            = true
      expiration_days                    = var.env == "prod" ? 90 : 30
      noncurrent_version_expiration_days = var.env == "prod" ? 30 : 7
    }
  ]
}
