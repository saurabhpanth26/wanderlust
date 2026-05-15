# Stack/redis.tf — ElastiCache Redis (no dedicated module; written inline)

resource "aws_elasticache_subnet_group" "redis" {
  name       = "${var.env}-redis-subnet-group"
  subnet_ids = module.networking.private_data_subnet_ids
  tags       = { Name = "${var.env}-redis-subnet-group" }
}

resource "aws_elasticache_replication_group" "redis" {
  replication_group_id       = "${var.env}-redis"
  description                = "${var.env} Redis cluster"
  node_type                  = var.redis_node_type
  num_cache_clusters         = var.redis_num_nodes
  parameter_group_name       = "default.redis7"
  engine_version             = "7.1"
  port                       = 6379
  subnet_group_name          = aws_elasticache_subnet_group.redis.name
  security_group_ids         = [module.security_groups.sg_redis_id]
  at_rest_encryption_enabled = true
  transit_encryption_enabled = false   # enable when app Redis client supports TLS
  automatic_failover_enabled = var.redis_num_nodes > 1

  tags = { Name = "${var.env}-redis" }
}
