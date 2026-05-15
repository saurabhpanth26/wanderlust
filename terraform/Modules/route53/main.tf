# Modules/route53/main.tf

# ── Hosted Zone ─────────────────────────────────────────────────────────────
resource "aws_route53_zone" "main" {
  name    = var.domain_name
  comment = "${var.env} — managed by Terraform"

  # Private zone requires a VPC association
  dynamic "vpc" {
    for_each = var.private_zone ? [var.vpc_id] : []
    content {
      vpc_id = vpc.value
    }
  }

  tags = { Name = "${var.env}-hz-${var.domain_name}" }
}

# ── ALB alias A-records ──────────────────────────────────────────────────────
# One record per entry in var.record_names — skipped when alb_dns_name is empty.
resource "aws_route53_record" "alb" {
  for_each = var.alb_dns_name != "" ? toset(var.record_names) : toset([])

  zone_id = aws_route53_zone.main.zone_id
  name    = each.value == "" ? var.domain_name : "${each.value}.${var.domain_name}"
  type    = "A"

  alias {
    name                   = var.alb_dns_name
    zone_id                = var.alb_zone_id
    evaluate_target_health = true
  }
}
