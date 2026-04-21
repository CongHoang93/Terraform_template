terraform {
  # define cloud provider
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.72.1"
    }

    ansible = {
      version = "~> 1.3.0"
      source  = "ansible/ansible"
    }

  }
}
provider "aws" {
  # The "default" instance of the provider
  profile = "443370672362_AdministratorAccess"
  region  = "ap-southeast-2"
  shared_config_files = ["~/.aws/config"]
  shared_credentials_files = ["~/.aws/credentials"]
  
  default_tags {
    tags = {
      Environment     = var.env
      map-migrated    = "migRSWNDA3T5I"
      Project         = var.project_name
      Maintainer      = "conghoang"
      Criticality     = "ordinary"
      Owner           = "conghoang"
      Deployment      = "Terraform"
    }
  }  
}

terraform {
  backend "s3" {
  }
}
provider "ansible" {
}
