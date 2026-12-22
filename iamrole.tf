resource "aws_iam_role" "role" {
  name = "Surya-EC2-Role-3"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = join(".", ["ec2", "amazonaws", "com"]) }
    }]
  })
}

resource "aws_iam_instance_profile" "profile" {
  name = "Surya-EC2-Profile-55s"
  role = aws_iam_role.role.name
}




