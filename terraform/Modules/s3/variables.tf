# Modules/s3/variables.tf
variable "env"         { type = string }
variable "bucket_name" { type = string }
variable "versioning" {
  type    = bool
  default = true
}
variable "lifecycle_rules" {
  type = list(object({
    id                                 = string
    enabled                            = bool
    expiration_days                    = number
    noncurrent_version_expiration_days = number
  }))
  default = []
}
