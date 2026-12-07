output "instance_id" {
  description = "Provisioned EC2 instance ID"
  value       = module.web_server.instance_id
}

output "public_ip" {
  description = "Public IP address of the EC2 web server"
  value       = module.web_server.public_ip
}

output "web_url" {
  description = "HTTP endpoint of the provisioned web server"
  value       = "http://${module.web_server.public_ip}"
}
