#Global variable
variable "env" {
}
variable "project_name" {
}

#VPC variable
variable "az_1" {
}
variable "az_2" {
}
variable "vpc_cidr" {
}
variable "public1_subnet_cidr" {
}
variable "public2_subnet_cidr" {
}
variable "application1_subnet_cidr" {
}
variable "application2_subnet_cidr" {
}
variable "db1_subnet_cidr" {
}
variable "db2_subnet_cidr" {
}

variable "public1_subnet_name" {
}
variable "public2_subnet_name" {
}
variable "application1_subnet_name" {
}
variable "application2_subnet_name" {
}
variable "db1_subnet_name" {
}
variable "db2_subnet_name" {
}


#S3 bucket
variable "log_bucket_name" {
}

variable "s3_lc_id" {
}
variable "s3_lc_enabled" {
}
variable "s3_lc_expiration_days" {
}
variable "s3_lc_noncurrent_version_expiration_days" {
}
variable "s3_lc_transition_to_glacier_days" {
}
#EC2
variable "bastion_private_ip" {
}
variable "wccoa_host1_private_ip" {
}
variable "wccoa_host2_private_ip" {
}
variable "k3s_master1_private_ip" {
}
variable "k3s_master2_private_ip" {
}
variable "k3s_master3_private_ip" {
}
variable "k3s_worker1_private_ip" {
}
variable "k3s_worker2_private_ip" {
}
variable "postgresql_db1_private_ip" {
}
variable "postgresql_db2_private_ip" {
}

