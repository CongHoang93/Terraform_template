module "S3" {
    source      = "./modules/S3"
    env         = var.env
    bucket_name = var.log_bucket_name
}

resource "aws_s3_bucket_policy" "vpc_logs_policy" {
  bucket = module.S3.bucket_id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Sid       = "AllowVPCAccessLogs",
        Effect    = "Allow",
        Principal = { Service = "delivery.logs.amazonaws.com" },
        Action    = "s3:PutObject",
        Resource  = "arn:aws:s3:::${var.log_bucket_name}/prefix-name/AWSLogs/*",
        Condition = {
          StringEquals = {
            "s3:x-amz-acl" = "bucket-owner-full-control"
          }
        }
      },
      {
        Sid       = "AllowBucketOwnership",
        Effect    = "Allow",
        Principal = { Service = "delivery.logs.amazonaws.com" },
        Action    = "s3:GetBucketAcl",
        Resource  = "arn:aws:s3:::${var.log_bucket_name}"
      }
    ]
  })
}


# Create Lifecycle Configuration cho S3 bucket
module "S3_lc" {
  source                = "./modules/S3_life_cycle"
  bucket_id             = module.S3.bucket_id
  s3_lc_id              = var.s3_lc_id
  s3_lc_enabled         = var.s3_lc_enabled
  s3_lc_expiration_days = var.s3_lc_expiration_days
  s3_lc_transition_to_glacier_days = var.s3_lc_transition_to_glacier_days
  s3_lc_noncurrent_version_expiration_days = var.s3_lc_noncurrent_version_expiration_days
}