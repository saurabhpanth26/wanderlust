# stacks/ssm/variables.tf
variable "env"      { type = string }
variable "app_name" { type = string }
variable "parameters" {
  type = map(object({ value = string, type = string }))
  default = {}
}
