locals {
  name = "${var.project}-${var.env}"
}

# Derniere image Amazon Linux 2023 publiee par AWS.
data "aws_ssm_parameter" "ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_security_group" "web" {
  name        = "${local.name}-web"
  description = "HTTP entrant, tout sortant"
  vpc_id      = var.vpc_id

  # checkov:skip=CKV_AWS_260:HTTP ouvert a tous, impose par l'architecture
  ingress {
    description = "HTTP depuis Internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Echec volontaire : SSH ouvert, pour verifier que la CI bloque la fusion.
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # checkov:skip=CKV_AWS_382:Trafic sortant complet, impose par l'architecture
  egress {
    description = "Tout le trafic sortant"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${local.name}-web" }
}

resource "aws_instance" "web" {
  # checkov:skip=CKV_AWS_88:Adresse IP publique imposee par l'architecture
  # checkov:skip=CKV2_AWS_41:Aucun role IAM necessaire, et le Learner Lab restreint IAM
  ami                         = data.aws_ssm_parameter.ami.value
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.web.id]
  associate_public_ip_address = true
  ebs_optimized               = true
  monitoring                  = true

  # IMDSv2 obligatoire.
  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    encrypted = true
  }

  user_data = templatefile("${path.module}/templates/user_data.sh.tpl", {
    project = var.project
    env     = var.env
  })
  # Le script ne tourne qu'au premier demarrage : une modification recree l'instance.
  user_data_replace_on_change = true

  tags = { Name = "${local.name}-web" }
}
