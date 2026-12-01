# IAM role for Staging EC2 to use AWS Systems Manager

resource "aws_iam_role" "staging_ssm_role" {
  name = "devops-staging-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })

  tags = merge(var.project_tags, {
    Name = "devops-staging-ssm-role"
  })
}

# Attach AWS-managed SSM permissions

resource "aws_iam_role_policy_attachment" "staging_ssm_policy" {
  role       = aws_iam_role.staging_ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Instance profile for Staging EC2

resource "aws_iam_instance_profile" "staging_ssm_profile" {
  name = "devops-staging-ssm-profile"
  role = aws_iam_role.staging_ssm_role.name
}

# Allow Staging EC2 to pull images from Amazon ECR

resource "aws_iam_role_policy_attachment" "staging_ecr_read" {
  role       = aws_iam_role.staging_ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}
