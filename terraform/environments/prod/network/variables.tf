variable "project" {
  description = "Nom du projet"
  type        = string
}

variable "env" {
  description = "Nom de l'environnement"
  type        = string
}

variable "region" {
  description = "Region AWS"
  type        = string
}

variable "vpc_cidr" {
  description = "Bloc CIDR du VPC"
  type        = string
}

variable "azs" {
  description = "Zones de disponibilite"
  type        = list(string)
}

variable "single_nat_gateway" {
  description = "Une seule NAT Gateway (true) ou une par zone (false)"
  type        = bool
}
