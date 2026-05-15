# Modules/rds/variables.tf
variable "env"               { type = string }
variable "vpc_id"            { type = string }
variable "subnet_ids"        { type = list(string) }
variable "sg_ids"            { type = list(string) }
variable "identifier"        { type = string }
variable "db_name"           { type = string }
variable "instance_class"    { type = string }
variable "allocated_storage" { type = number }
variable "multi_az" {
  type    = bool
  default = false
}
variable "deletion_protection" {
  type    = bool
  default = false
}
variable "skip_final_snapshot" {
  type    = bool
  default = true
}
