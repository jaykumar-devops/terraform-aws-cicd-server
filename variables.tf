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
variable "public_key_path" {
  description = "Path to the public SSH key that is uploaded to AWS"
  type        = string
  default     = "~/.ssh/id_ed25519_cicd_server.pub"
}
variable "instance_type" {
  description = "EC2 instance size"
  type        = string
  default     = "t3.micro"
}
variable "backup_bucket_name" {
  description = "Globally unique name of the S3 bucket for database backups"
  type        = string
  default     = "jay-tf-db-backups-48213"
}
