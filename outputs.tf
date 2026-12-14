output "public_ip" {
  description = "Public IP of the server"
  value       = aws_instance.server.public_ip
}

output "ssh_command" {
  description = "Command to log in"
  value       = "ssh -i ~/.ssh/id_ed25519_cicd_server ubuntu@${aws_instance.server.public_ip}"
}
output "backup_bucket" {
  value = aws_s3_bucket.backups.bucket
}
