output "vpc_id" {
  description = "Identifiant du VPC"
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "Sous-reseaux publics"
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Sous-reseaux prives"
  value       = module.network.private_subnet_ids
}
