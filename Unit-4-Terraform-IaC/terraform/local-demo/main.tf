terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

resource "random_pet" "server_name" {
  length    = 2
  separator = "-"
}

resource "random_integer" "app_port" {
  min = 8000
  max = 8999
}

resource "local_file" "server_info" {
  filename = "${path.module}/generated/server-info.txt"
  content = <<-EOT
    INT-333 Terraform Local Lab
    Environment : ${var.environment}
    Server ID   : ${random_pet.server_name.id}
    App Port    : ${random_integer.app_port.result}
  EOT
  file_permission = "0644"
}
