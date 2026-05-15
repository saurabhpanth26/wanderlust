# Modules/alb/variables.tf
variable "env"                { type = string }
variable "vpc_id"             { type = string }
variable "subnet_ids"         { type = list(string) }
variable "sg_ids"             { type = list(string) }
variable "target_instance_id" { type = string }
variable "app_port" {
  type    = number
  default = 3000
}
variable "health_check_path" {
  type    = string
  default = "/health"
}
variable "certificate_arn" {
  type    = string
  default = ""
}
variable "enable_https" {
  type    = bool
  default = false
}
