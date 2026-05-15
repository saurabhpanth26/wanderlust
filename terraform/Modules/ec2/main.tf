# stacks/ec2/main.tf

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]  # Canonical
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# ── IAM role for EC2 (SSM + S3 + CloudWatch) ──────────────────────────────
resource "aws_iam_role" "ec2" {
  name = "${var.env}-${var.name}-ec2-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ec2.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_role_policy_attachment" "cloudwatch" {
  role       = aws_iam_role.ec2.name
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
}

resource "aws_iam_role_policy" "s3_artifacts" {
  count = var.enable_iam_policies ? 1 : 0
  name  = "${var.env}-${var.name}-s3-artifacts"
  role  = aws_iam_role.ec2.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["s3:GetObject", "s3:ListBucket"]
      Resource = [
        "arn:aws:s3:::myapp-artifacts-${var.env}",
        "arn:aws:s3:::myapp-artifacts-${var.env}/*"
      ]
    }]
  })
}

resource "aws_iam_role_policy" "ssm_parameters" {
  count = var.enable_iam_policies ? 1 : 0
  name  = "${var.env}-${var.name}-ssm-params"
  role  = aws_iam_role.ec2.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["ssm:GetParameter", "ssm:GetParametersByPath"]
      Resource = "arn:aws:ssm:*:*:parameter/myapp/${var.env}/*"
    }]
  })
}

resource "aws_iam_instance_profile" "ec2" {
  name = "${var.env}-${var.name}-instance-profile"
  role = aws_iam_role.ec2.name
}

# ── EC2 Instance ───────────────────────────────────────────────────────────
resource "aws_instance" "main" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.sg_ids
  iam_instance_profile        = aws_iam_instance_profile.ec2.name
  associate_public_ip_address = false   # always private
  key_name                    = var.key_name

  user_data = var.user_data

  # Enforce IMDSv2 — blocks SSRF-based credential theft
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = var.root_volume_size
    encrypted             = true
    delete_on_termination = true
  }

  tags = { Name = "${var.env}-${var.name}-ec2" }

  lifecycle {
    ignore_changes = [ami, user_data]  # don't replace on AMI update
  }
}
