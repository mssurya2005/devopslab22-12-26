resource "aws_instance" "surya1_instance" {
  ami                    = var.ec2_ami_id
  instance_type          = var.ec2_instance_type
  key_name               = aws_key_pair.kp.key_name
  vpc_security_group_ids = [aws_security_group.rdp.id]
  iam_instance_profile   = aws_iam_instance_profile.profile.name
  tags = {
    Name = "Surya-EC2-Instance-10143s"
  }

}


resource "tls_private_key" "pk" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "kp" {
  key_name   = "surya-key-2"
  public_key = tls_private_key.pk.public_key_openssh
}

resource "local_file" "pem" {
  filename = "${path.module}/surya-key-2.pem"
  content  = tls_private_key.pk.private_key_pem
}

