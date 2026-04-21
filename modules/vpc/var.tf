variable "env" {
  description = "The environment of the project."
  type        = string
}

variable "project_name" {
  description = "The name of the project."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
}

variable "public_subnet_configs" {
  description = "List of public subnets with CIDR and AZ."
  type        = map(object({
    cidr_block = string
    az         = string
    name       = string
  }))
}

variable "app_private_subnet_configs" {
  description = "List of application private subnets with CIDR and AZ."
  type        = map(object({
    cidr_block = string
    az         = string
    name       = string
  }))
}

variable "db_private_subnet_configs" {
  description = "List of database private subnets with CIDR and AZ."
  type        = map(object({
    cidr_block = string
    az         = string
    name       = string
  }))
}


variable "create_nat_gateway" {
  description = "Flag to create NAT gateway."
  type        = bool
  default     = true
}

# variable "create_db_subnet_group" {
#   description = "Flag to create DB subnet group."
#   type        = bool
#   default     = false
# }

# variable "create_cache_subnet_group" {
#   description = "Flag to create cache subnet group."
#   type        = bool
#   default     = false
# }

variable "vpc_log_destination" {
  description = "The destination for VPC Flow Logs."
  type        = string
}

# variable "tags" {
#   description = "Tags to assign to resources."
#   type        = map(string)
#   default     = {}
# }