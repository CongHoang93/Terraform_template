#VPC output
output "vpc_id" {
  value = module.vpc.vpc_id
}
output "public_subnet" {
  value = module.vpc.public_subnet_ids
}
output "app_private_subnet_id" {
  value = module.vpc.private_app_subnet_ids
}
output "db_subnet_id" {
  value = module.vpc.private_db_subnet_ids
}


# S3 output
output "bucket_arn" {
  value = module.S3.bucket_arn
}
output "bucket_id" {
  value = module.S3.bucket_id
}

#pem key
output "private_key_pem" {
  value     = tls_private_key.this.private_key_pem 
  sensitive = true                         
}

# EC2 output
output "bastion_host_publicip" {
  value = module.bastion_host.public_ip
}
# output "wccoa01_private_ip" {
#   value = module.wccoa_host1.private_ip
# }