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

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
}

variable "state_bucket" {
  description = "Bucket d'etat de l'environnement"
  type        = string
}
