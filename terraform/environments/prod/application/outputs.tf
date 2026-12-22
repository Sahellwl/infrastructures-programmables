output "public_dns" {
  description = "Nom DNS public du serveur web"
  value       = module.application.public_dns
}

output "public_ip" {
  description = "Adresse IP publique du serveur web"
  value       = module.application.public_ip
}

output "instance_type" {
  description = "Type d'instance deploye"
  value       = module.application.instance_type
}
