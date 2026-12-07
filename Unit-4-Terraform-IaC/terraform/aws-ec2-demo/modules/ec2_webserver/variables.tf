variable "environment" {
  description = "Deployment environment name"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance size"
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "Allowed SSH CIDR range"
  type        = string
  default     = "0.0.0.0/0"
}

variable "ssh_public_key_name" {
  description = "EC2 key pair name"
  type        = string
  default     = null
}
