# Modules/security-groups/main.tf

# ── ALB SG ─────────────────────────────────────────────────────────────────
resource "aws_security_group" "alb" {
  name        = "${var.env}-sg-alb"
  vpc_id      = var.vpc_id
  description = "ALB - public HTTPS/HTTP"

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTPS from internet"
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP redirect to HTTPS"
  }
  egress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Forward to app port"
  }
  tags = { Name = "${var.env}-sg-alb" }
}

# ── App EC2 SG ─────────────────────────────────────────────────────────────
resource "aws_security_group" "app" {
  name        = "${var.env}-sg-app"
  vpc_id      = var.vpc_id
  description = "App EC2 - accepts from ALB and runner only"

  ingress {
    from_port       = 3000
    to_port         = 3000
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
    description     = "App traffic from ALB only"
  }
  ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.runner.id]
    description     = "SSH deploy from runner only"
  }
  egress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Outbound HTTPS via NAT - npm, OS updates, SSM"
  }
  tags = { Name = "${var.env}-sg-app" }
}

# Cross-SG egress rules added after all SGs exist to break the create-cycle
resource "aws_security_group_rule" "app_to_rds" {
  type                     = "egress"
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  security_group_id        = aws_security_group.app.id
  source_security_group_id = aws_security_group.rds.id
  description              = "MySQL to RDS"
}

resource "aws_security_group_rule" "app_to_redis" {
  type                     = "egress"
  from_port                = 6379
  to_port                  = 6379
  protocol                 = "tcp"
  security_group_id        = aws_security_group.app.id
  source_security_group_id = aws_security_group.redis.id
  description              = "Redis"
}

# ── Runner SG ──────────────────────────────────────────────────────────────
resource "aws_security_group" "runner" {
  name        = "${var.env}-sg-runner"
  vpc_id      = var.vpc_id
  description = "Self-hosted runner - no inbound, outbound only"

  egress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "GitHub API + AWS services"
  }
  tags = { Name = "${var.env}-sg-runner" }
}

resource "aws_security_group_rule" "runner_ssh_to_app" {
  type                     = "egress"
  from_port                = 22
  to_port                  = 22
  protocol                 = "tcp"
  security_group_id        = aws_security_group.runner.id
  source_security_group_id = aws_security_group.app.id
  description              = "SSH deploy to app servers"
}

# ── Redis SG ───────────────────────────────────────────────────────────────
resource "aws_security_group" "redis" {
  name        = "${var.env}-sg-redis"
  vpc_id      = var.vpc_id
  description = "Redis - app servers only"
  tags        = { Name = "${var.env}-sg-redis" }
}

resource "aws_security_group_rule" "redis_from_app" {
  type                     = "ingress"
  from_port                = 6379
  to_port                  = 6379
  protocol                 = "tcp"
  security_group_id        = aws_security_group.redis.id
  source_security_group_id = aws_security_group.app.id
  description              = "Redis from app only"
}

# ── RDS SG ─────────────────────────────────────────────────────────────────
resource "aws_security_group" "rds" {
  name        = "${var.env}-sg-rds"
  vpc_id      = var.vpc_id
  description = "RDS MySQL - app servers only"
  tags        = { Name = "${var.env}-sg-rds" }
}

resource "aws_security_group_rule" "rds_from_app" {
  type                     = "ingress"
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rds.id
  source_security_group_id = aws_security_group.app.id
  description              = "MySQL from app only"
}
