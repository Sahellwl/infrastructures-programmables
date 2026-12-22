variable "project" {
  description = "Nom du projet, prefixe des ressources"
  type        = string
}

variable "env" {
  description = "Nom de l'environnement"
  type        = string
}

variable "vpc_cidr" {
  description = "Bloc CIDR du VPC (/16)"
  type        = string
}

variable "azs" {
  description = "Zones de disponibilite"
  type        = list(string)
}

variable "single_nat_gateway" {
  description = "true : une NAT Gateway partagee ; false : une par zone"
  type        = bool
}
