terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "web_server" {
  source = "./modules/ec2_webserver"

  environment         = var.environment
  instance_type       = var.instance_type
  allowed_ssh_cidr    = var.allowed_ssh_cidr
  ssh_public_key_name = var.ssh_public_key_name
}
