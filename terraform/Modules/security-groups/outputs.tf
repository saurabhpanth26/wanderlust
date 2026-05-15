# stacks/security-groups/outputs.tf
output "sg_alb_id"     { value = aws_security_group.alb.id }
output "sg_app_id"     { value = aws_security_group.app.id }
output "sg_runner_id"  { value = aws_security_group.runner.id }
output "sg_redis_id"   { value = aws_security_group.redis.id }
output "sg_rds_id"     { value = aws_security_group.rds.id }

# Aliases for env-specific references
output "sg_app_dev_id"  { value = aws_security_group.app.id }
output "sg_app_prod_id" { value = aws_security_group.app.id }
