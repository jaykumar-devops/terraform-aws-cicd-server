resource "aws_key_pair" "server" {
  key_name   = "${var.project_name}-key"
  public_key = file(pathexpand(var.public_key_path))
}
# Latest official Ubuntu 24.04 image, looked up at plan time
data "aws_ssm_parameter" "ubuntu_ami" {
  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

resource "aws_instance" "server" {
  ami                         = data.aws_ssm_parameter.ubuntu_ami.value
  instance_type               = var.instance_type
  key_name                    = aws_key_pair.server.key_name
  vpc_security_group_ids      = [aws_security_group.server.id]
  user_data                   = file("${path.module}/user_data.sh")
  user_data_replace_on_change = true
  subnet_id                   = aws_subnet.public.id
  iam_instance_profile        = aws_iam_instance_profile.server.name

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name = var.project_name
  }
}
