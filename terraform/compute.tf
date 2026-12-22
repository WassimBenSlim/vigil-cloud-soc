data "aws_ssm_parameter" "ubuntu" {
  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

resource "aws_instance" "web" {
  ami           = data.aws_ssm_parameter.ubuntu.value
  instance_type = "t3.small"

  subnet_id                   = aws_subnet.this["web"].id
  vpc_security_group_ids      = [aws_security_group.web.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2.name
  associate_public_ip_address = true

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name = "vigil-web"
  }

}

resource "aws_instance" "db" {
  ami           = data.aws_ssm_parameter.ubuntu.value
  instance_type = "t3.small"

  subnet_id                   = aws_subnet.this["db"].id
  vpc_security_group_ids      = [aws_security_group.db.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2.name
  associate_public_ip_address = true

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name = "vigil-db"
  }

}

resource "aws_instance" "attacker" {
  ami           = data.aws_ssm_parameter.ubuntu.value
  instance_type = "t3.small"

  subnet_id                   = aws_subnet.this["attacker"].id
  vpc_security_group_ids      = [aws_security_group.attacker.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2.name
  associate_public_ip_address = true

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name = "vigil-attacker"
  }

}

resource "aws_instance" "wazuh" {
  ami           = data.aws_ssm_parameter.ubuntu.value
  instance_type = "m7i-flex.large"

  subnet_id                   = aws_subnet.this["mgmt"].id
  vpc_security_group_ids      = [aws_security_group.wazuh.id]
  iam_instance_profile        = aws_iam_instance_profile.wazuh.name
  associate_public_ip_address = true

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_size = 50
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name = "vigil-wazuh"
  }

}