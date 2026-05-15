# Modules/route53/variables.tf
variable "env"         { type = string }
variable "domain_name" { type = string }

variable "private_zone" {
  type    = bool
  default = false
}
variable "vpc_id" {
  type    = string
  default = null
}

# ALB alias target — required when create_alb_records = true
variable "alb_dns_name" {
  type    = string
  default = ""
}
variable "alb_zone_id" {
  type    = string
  default = ""
}

variable "record_names" {
  type    = list(string)
  default = ["", "www"]
}
