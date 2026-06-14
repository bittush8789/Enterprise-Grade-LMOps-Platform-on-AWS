resource "aws_opensearch_domain" "vector_db" {
  domain_name    = "${var.environment}-opensearch"
  engine_version = "OpenSearch_2.11"

  cluster_config {
    instance_type          = var.instance_type
    instance_count         = var.instance_count
    zone_awareness_enabled = length(var.subnet_ids) > 1 ? true : false

    dynamic "zone_awareness_config" {
      for_each = length(var.subnet_ids) > 1 ? [1] : []
      content {
        availability_zone_count = min(3, length(var.subnet_ids))
      }
    }
  }

  vpc_options {
    subnet_ids         = length(var.subnet_ids) > 1 ? slice(var.subnet_ids, 0, min(3, length(var.subnet_ids))) : [var.subnet_ids[0]]
    security_group_ids = var.security_group_ids
  }

  ebs_options {
    ebs_enabled = true
    volume_size = 20
    volume_type = "gp3"
  }

  encrypt_at_rest {
    enabled    = true
    kms_key_id = var.kms_key_arn
  }

  node_to_node_encryption {
    enabled = true
  }

  domain_endpoint_options {
    enforce_https       = true
    tls_security_policy = "Policy-Min-TLS-1-2-2019-07"
  }

  access_policies = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = {
          AWS = "*"
        }
        Action   = "es:*"
        Resource = "arn:aws:es:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:domain/${var.environment}-opensearch/*"
      }
    ]
  })

  tags = var.tags
}

data "aws_region" "current" {}
data "aws_caller_identity" "current" {}
