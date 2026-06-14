resource "aws_s3_bucket" "data_lake" {
  bucket        = "enterprise-lmops-datalake-${var.environment}"
  force_destroy = var.environment == "dev" ? true : false

  tags = var.tags
}

resource "aws_s3_bucket_versioning" "data_lake" {
  bucket = aws_s3_bucket.data_lake.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "data_lake" {
  bucket = aws_s3_bucket.data_lake.id

  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = var.kms_key_arn
      sse_algorithm     = "aws:kms"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "data_lake" {
  bucket = aws_s3_bucket.data_lake.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket" "mlflow_models" {
  bucket        = "enterprise-lmops-mlflow-models-${var.environment}"
  force_destroy = var.environment == "dev" ? true : false

  tags = var.tags
}

resource "aws_s3_bucket_versioning" "mlflow_models" {
  bucket = aws_s3_bucket.mlflow_models.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "mlflow_models" {
  bucket = aws_s3_bucket.mlflow_models.id

  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = var.kms_key_arn
      sse_algorithm     = "aws:kms"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "mlflow_models" {
  bucket = aws_s3_bucket.mlflow_models.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
