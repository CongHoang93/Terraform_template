module "vpc" {
  source                    = "./modules/vpc" 
  env                       = var.env
  project_name              = var.project_name
  vpc_cidr                  = var.vpc_cidr
  public_subnet_configs     = {
    subnet1 = { cidr_block  = var.public1_subnet_cidr, az = var.az_1, name = var.public1_subnet_name }
    subnet2 = { cidr_block  = var.public2_subnet_cidr, az = var.az_2, name = var.public2_subnet_name }
  }
  app_private_subnet_configs = {
    subnet1 = { cidr_block = var.application1_subnet_cidr, az = var.az_1, name = var.application1_subnet_name }
    subnet2 = { cidr_block = var.application2_subnet_cidr, az = var.az_2, name = var.application2_subnet_name }
  }
  db_private_subnet_configs  = {
    subnet1 = { cidr_block = var.db1_subnet_cidr, az = var.az_1, name = var.db1_subnet_name }
    subnet2 = { cidr_block = var.db2_subnet_cidr, az = var.az_2, name = var.db2_subnet_name }
  }

  vpc_log_destination        = module.S3.bucket_arn

}

