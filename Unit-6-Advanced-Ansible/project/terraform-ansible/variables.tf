variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "Allowed SSH CIDR block"
  type        = string
  default     = "0.0.0.0/0"
}

variable "key_name" {
  description = "Existing AWS EC2 Key Pair name"
  type        = string
}

variable "private_key_path" {
  description = "Local path to SSH private key (.pem)"
  type        = string
}

variable "ssh_user" {
  description = "SSH login user for Ubuntu AMI"
  type        = string
  default     = "ubuntu"
}
