# Stack/data.tf — shared data sources available to all stack resources

data "aws_caller_identity" "current" {}
data "aws_region" "current" {}