# Create Lifecycle Configuration cho S3 bucket
resource "aws_s3_bucket_lifecycle_configuration" "this" {
  bucket = var.bucket_id

  rule {
    id = var.s3_lc_id
    status = var.s3_lc_enabled
    expiration {
      days = var.s3_lc_expiration_days
    }

    transition {
      days = var.s3_lc_transition_to_glacier_days
      storage_class = "GLACIER"
    }

    noncurrent_version_expiration  {
      noncurrent_days = var.s3_lc_noncurrent_version_expiration_days
    }

  }
}