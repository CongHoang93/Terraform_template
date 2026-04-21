#Global variable
project_name	= "wht"
env             = "dev"

# VPC variable
az_1                        = "ap-southeast-2a"
az_2                        = "ap-southeast-2c"
vpc_cidr                    = "10.138.0.0/23"
public1_subnet_cidr         = "10.138.1.0/27"
public2_subnet_cidr         = "10.138.1.32/27"
application1_subnet_cidr    = "10.138.0.0/25"
application2_subnet_cidr    = "10.138.0.128/25"
db1_subnet_cidr             = "10.138.1.64/27"
db2_subnet_cidr             = "10.138.1.96/27"

public1_subnet_name         = "wht-dev-public1-subnet"
public2_subnet_name         = "wht-dev-public2-subnet"
application1_subnet_name    = "wht-dev-app1-subnet"
application2_subnet_name    = "wht-dev-app2-subnet"
db1_subnet_name             = "wht-dev-db1-subnet"
db2_subnet_name             = "wht-dev-db2-subnet"


#S3 bucket name
log_bucket_name             = "wht-vpc-log-bucket"

#S3 bucket policy
s3_lc_id                         = "logs-retention-policy"
s3_lc_enabled                    = "Enabled"
s3_lc_expiration_days            = 180
s3_lc_transition_to_glacier_days = 30
s3_lc_noncurrent_version_expiration_days = null

#EC2
bastion_private_ip          = "10.138.1.10"
wccoa_host1_private_ip      = "10.138.0.10"
wccoa_host2_private_ip      = "10.138.0.150"
k3s_master1_private_ip      = "10.138.0.8"
k3s_master2_private_ip      = "10.138.0.4"
k3s_worker1_private_ip      = "10.138.0.5"
k3s_worker2_private_ip      = "10.138.0.6"
k3s_master3_private_ip      = "10.138.0.7"
postgresql_db1_private_ip   = "10.138.1.70"
postgresql_db2_private_ip   = "10.138.1.100"