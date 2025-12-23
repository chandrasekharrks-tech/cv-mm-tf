output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_route_table_ids" {
  description = "The ID of the common public route table"
  value       = module.vpc.public_route_table_ids
}

output "private_route_table_ids" {
  description = "List of IDs of separate private route tables"
  value       = module.vpc.private_route_table_ids
}