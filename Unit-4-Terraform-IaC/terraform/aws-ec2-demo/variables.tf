variable "aws_region" {
  description = "AWS region to deploy resources into"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment tag (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH into the instance (restrict to your IP in production)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "ssh_public_key_name" {
  description = "Optional existing EC2 key pair name (leave null to skip key attachment)"
  type        = string
  default     = null
}
