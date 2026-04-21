#define variable for S3 bucket
variable "bucket_id" {
  type = string
}
variable "s3_lc_id" {
  type = string
}
variable "s3_lc_enabled" {
  type = string
}
variable "s3_lc_expiration_days" {
  type = number
}
variable "s3_lc_transition_to_glacier_days" {
  type = number
}
variable "s3_lc_noncurrent_version_expiration_days" {
  type = string
  default = null
}