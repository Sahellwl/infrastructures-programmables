output "vpc_id" {
  description = "Identifiant du VPC"
  value       = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "Sous-reseaux publics, dans l'ordre des zones"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "Sous-reseaux prives, dans l'ordre des zones"
  value       = aws_subnet.private[*].id
}
