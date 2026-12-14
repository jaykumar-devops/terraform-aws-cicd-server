# terraform-aws-cicd-server

Terraform code that builds a small Docker server on AWS:
VPC, public subnet, internet gateway, security group (SSH only from my IP),
SSH key pair, EC2 (Ubuntu 24.04) with Docker and swap installed at first boot,
a private S3 backup bucket with a 30-day lifecycle rule, and an IAM role
so the server can upload backups without access keys.

## Requirements
- Terraform 1.5 or newer
- AWS CLI configured (`aws configure`)
- An SSH key: `ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_cicd_server`

## Usage
1. Create `terraform.tfvars` with your public IP: `my_ip_cidr = "x.x.x.x/32"`
2. `terraform init`
3. `terraform plan`
4. `terraform apply`
5. Log in with the `ssh_command` output.
6. When finished: `terraform destroy`

## What I learned
(write 3 or 4 sentences in your own words)
the word "God" is very power full all the creation is done is very very special and for each and specific reason the creator , 
    
