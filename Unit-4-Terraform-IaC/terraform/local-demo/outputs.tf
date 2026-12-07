output "generated_server_id" {
  description = "Random server name created by Terraform"
  value       = random_pet.server_name.id
}

output "assigned_port" {
  description = "Randomly assigned application port"
  value       = random_integer.app_port.result
}

output "output_file_path" {
  description = "Path to the Terraform-managed local configuration file"
  value       = local_file.server_info.filename
}
