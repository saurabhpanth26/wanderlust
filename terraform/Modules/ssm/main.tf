# stacks/ssm/main.tf
# Creates non-sensitive SSM parameters.
# NEVER put secrets (passwords, tokens) in Terraform — use aws cli or Secrets Manager.

resource "aws_ssm_parameter" "params" {
  for_each = var.parameters

  name  = "/myapp/${var.env}/${each.key}"
  type  = each.value.type
  value = each.value.value

  tags = { Environment = var.env }

  lifecycle {
    ignore_changes = [value]  # don't overwrite values changed outside Terraform
  }
}
