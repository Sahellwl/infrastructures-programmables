output "public_dns" {
  description = "Nom DNS public du serveur web"
  value       = aws_instance.web.public_dns
}

output "public_ip" {
  description = "Adresse IP publique du serveur web"
  value       = aws_instance.web.public_ip
}

output "instance_type" {
  description = "Type d'instance deploye"
  value       = aws_instance.web.instance_type
}
