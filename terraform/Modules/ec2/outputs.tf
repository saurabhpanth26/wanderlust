# stacks/ec2/outputs.tf
output "instance_id"  { value = aws_instance.main.id }
output "private_ip"   { value = aws_instance.main.private_ip }
output "iam_role_name" { value = aws_iam_role.ec2.name }
