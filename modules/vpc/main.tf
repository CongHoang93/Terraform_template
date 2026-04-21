resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true

  tags = {
    Environment = var.env
    Name = var.project_name != "" ? "${var.project_name}-${var.env}-vpc" : "vpc"
  }
}

# Define the internet gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.this.id

  tags = {
    Environment = var.env
    Name = var.project_name != "" ? "${var.project_name}-igw" : "igw"
  }
}

# Request EIP
resource "aws_eip" "nat" {
  tags = {
    Environment = var.env
    Name = var.project_name != "" ? "${var.project_name}-nat-gateway-ip" : "nat-gateway-ip"
  }
}

# Define the NAT gateway
resource "aws_nat_gateway" "natgw" {
  allocation_id = aws_eip.nat.id
  subnet_id     = values(aws_subnet.public)[0].id

  tags = {
    Environment = var.env
    Name = var.project_name != "" ? "${var.project_name}-nat-gw" : "nat-gw"
  }
}

# Public Subnets
resource "aws_subnet" "public" {
  for_each = tomap(var.public_subnet_configs)
  vpc_id   = aws_vpc.this.id
  cidr_block        = each.value.cidr_block
  availability_zone = each.value.az
  map_public_ip_on_launch = true
  tags = merge(
    {
      Name = each.value.name
    }
  )
}

# Application Private Subnets
resource "aws_subnet" "private_app" {
  for_each = tomap(var.app_private_subnet_configs)
  vpc_id   = aws_vpc.this.id
  cidr_block        = each.value.cidr_block
  availability_zone = each.value.az
  map_public_ip_on_launch = false
  tags = merge(
    {
      Name = each.value.name
    }
  )
}

# Application Private Subnets
resource "aws_subnet" "private_db" {
  for_each = tomap(var.db_private_subnet_configs)
  vpc_id   = aws_vpc.this.id
  cidr_block        = each.value.cidr_block
  availability_zone = each.value.az
  map_public_ip_on_launch = false
  tags = merge(
    {
      Name = each.value.name
    }
  )
}

# Database Private Subnets
# resource "aws_subnet" "private_db" {
#   count = var.create_db_subnet_group ? length(var.db_private_subnet_configs) : 0
#   vpc_id = aws_vpc.this.id
#   cidr_block        = element(var.db_private_subnet_configs, count.index).cidr_block
#   availability_zone = element(var.db_private_subnet_configs, count.index).az
#   map_public_ip_on_launch = false
#   tags = merge(
#     {
#       Name = "${var.project_name}-db-${count.index + 1}"
#     }
#   )
# }


# # DB Subnet Group
# resource "aws_db_subnet_group" "this" {
#   count       = var.create_db_subnet_group ? 1 : 0
#   name        = var.project_name != "" ? lower("${var.project_name}-db-subnet-group") : "db-subnet-group"
#   subnet_ids  = aws_subnet.private_db.*.id
#   description = "DB subnet group"
# }

# # # Define Subnet Group for cache
# # resource "aws_elasticache_subnet_group" "cache_subnet_group" {
# #   name        = var.project_name != "" ? lower("${var.project_name}-cache-subnet-group") : "cache-subnet-group"
# #   description = "Group of private subnets"
# #   subnet_ids  = [aws_subnet.application1-private-subnet.id, aws_subnet.application2-private-subnet.id]
# #   tags = {
# #     Environment = var.env
# #   }
# # }

# # Cache Subnet Group
# resource "aws_elasticache_subnet_group" "this" {
#   count       = var.create_cache_subnet_group ? 1 : 0
#   name        = var.project_name != "" ? lower("${var.project_name}-cache-subnet-group") : "cache-subnet-group"
#   subnet_ids  = aws_subnet.private_app.*.id
#   description = "Cache subnet group"
# }

# Route Tables
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id
}

resource "aws_route" "public" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public" {
  for_each       = aws_subnet.public
  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.this.id
}

resource "aws_route" "private" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.natgw.id
}

resource "aws_route_table_association" "private" {
  for_each       = aws_subnet.private_app
  subnet_id      = each.value.id
  route_table_id = aws_route_table.private.id
}

# # VPC Flow Logs
# resource "aws_flow_log" "this" {
#   log_destination      = var.vpc_log_destination
#   traffic_type         = "ALL"
#   vpc_id               = aws_vpc.this.id
#   log_destination_type = "s3"
#   log_format = "$${version} $${vpc-id} $${subnet-id} $${instance-id} $${interface-id} $${account-id} $${type} $${srcaddr} $${dstaddr} $${srcport} $${dstport} $${protocol} $${packets} $${bytes} $${start} $${end} $${action} $${tcp-flags}"

# }

