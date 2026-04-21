output "vpc_id" {
  value = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "List of public subnet IDs."
  value       = [for subnet in aws_subnet.public : subnet.id]
}

output "private_app_subnet_ids" {
  value       = [for subnet in aws_subnet.private_app : subnet.id]
}

output "private_db_subnet_ids" {
  value = [for subnet in aws_subnet.private_db : subnet.id]
}

# output "db_subnet_group_id" {
#   value = var.create_db_subnet_group ? aws_db_subnet_group.this[0].id : null
# }

# output "cache_subnet_group_id" {
#   value = var.create_cache_subnet_group ? aws_elasticache_subnet_group.this[0].id : null
# }
