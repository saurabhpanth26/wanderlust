# Modules/aws-networking/variables.tf
variable "env"    { type = string }
variable "region" { type = string }
variable "vpc_cidr" { type = string }
variable "azs" { type = list(string) }

variable "public_subnets"       { type = list(string) }
variable "private_app_subnets"  { type = list(string) }
variable "private_data_subnets" { type = list(string) }
variable "management_subnets"   { type = list(string) }

variable "enable_flow_logs" {
  type    = bool
  default = true
}
variable "enable_nat_gateway" {
  type    = bool
  default = true
}
variable "single_nat_gateway" {
  type    = bool
  default = false
}
