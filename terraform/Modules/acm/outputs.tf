# Modules/acm/outputs.tf
output "certificate_arn" {
  value       = aws_acm_certificate_validation.main.certificate_arn
  description = "ARN of the validated ACM certificate — safe to pass to ALB."
}

output "certificate_domain" {
  value = aws_acm_certificate.main.domain_name
}
