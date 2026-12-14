variable "aws_region" {
  description = "AWS region where everything is created"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name prefix for all resources"
  type        = string
  default     = "cicd-server"
}

variable "my_ip_cidr" {
  description = "Your public IP in CIDR format, used later to allow SSH only from you"
  type        = string
}
