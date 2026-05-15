1. Create a Key-Pair on your AWS Account
   Dev : wanderlust-dev
   Prod : wanderlust-prod

2.  terragrunt apply -target=module.route53 -auto-approve

3. Add NS recored to wanderlust hosted zone