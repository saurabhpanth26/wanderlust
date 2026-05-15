# Modules/ec2/variables.tf
variable "env"           { type = string }
variable "name"          { type = string }
variable "instance_type" { type = string }
variable "subnet_id"     { type = string }
variable "sg_ids"        { type = list(string) }
variable "enable_iam_policies" {
  type    = bool
  default = true
}
variable "user_data" {
  type    = string
  default = ""
}
variable "role_name" {
  type    = string
  default = ""
}
variable "root_volume_size" {
  type    = number
  default = 20
}
variable "key_name" {
  type    = string
  default = null
}
