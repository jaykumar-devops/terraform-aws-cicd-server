# Look up the default VPC instead of hard-coding its ID
data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "server" {
  name        = "${var.project_name}-sg"
  description = "Firewall for the CI/CD practice server"
  vpc_id      = data.aws_vpc.default.id
}

# SSH only from your own IP
resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.server.id
  description       = "SSH from my IP only"
  cidr_ipv4         = var.my_ip_cidr
  ip_protocol       = "tcp"
  from_port         = 22
  to_port           = 22
}

# Website traffic from anywhere
resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.server.id
  description       = "HTTP from anywhere"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
}

# Allow the server to reach the internet (updates, Docker pulls)
resource "aws_vpc_security_group_egress_rule" "all_out" {
  security_group_id = aws_security_group.server.id
  description       = "All outbound traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
