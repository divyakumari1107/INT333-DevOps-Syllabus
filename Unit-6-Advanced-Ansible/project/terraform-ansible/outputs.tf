output "ec2_public_ip" {
  description = "Public IP of the provisioned instance"
  value       = aws_instance.app_server.public_ip
}

output "web_url" {
  description = "HTTP URL after Ansible configuration"
  value       = "http://${aws_instance.app_server.public_ip}/"
}

output "inventory_file" {
  description = "Generated Ansible inventory path"
  value       = local_file.ansible_inventory.filename
}
