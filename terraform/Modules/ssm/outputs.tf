# stacks/ssm/outputs.tf
output "parameter_names" {
  value = { for k, v in aws_ssm_parameter.params : k => v.name }
}
