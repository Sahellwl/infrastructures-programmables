variable "project" {
  description = "Nom du projet, prefixe des ressources"
  type        = string
}

variable "env" {
  description = "Nom de l'environnement"
  type        = string
}

variable "vpc_id" {
  description = "VPC du security group"
  type        = string
}

variable "subnet_id" {
  description = "Sous-reseau public de l'instance"
  type        = string
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
}
