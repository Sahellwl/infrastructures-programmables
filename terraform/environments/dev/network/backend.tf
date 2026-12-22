terraform {
  backend "s3" {
    bucket  = "heh-tfstate-dev-sahellwl"
    key     = "network/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
