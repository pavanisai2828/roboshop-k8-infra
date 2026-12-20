
# IAM role trusted by EC2
resource "aws_iam_role" "bastion" {
  name = "${var.project_name}-${var.environment}-bastion-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name        = "${var.project_name}-${var.environment}-bastion-role"
    Environment = var.environment
    Project     = var.project_name
  }
}

# Allow bastion to describe the EKS cluster

resource "aws_iam_role_policy" "bastion_eks" {
  name = "${var.project_name}-${var.environment}-bastion-eks-policy"
  role = aws_iam_role.bastion.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "eks:DescribeCluster",
          "eks:ListAddons"
        ]
        Resource = "*"
      }
    ]
  })
}


# Instance profile connects IAM role to EC2
resource "aws_iam_instance_profile" "bastion" {
  name = "${var.project_name}-${var.environment}-bastion-profile"
  role = aws_iam_role.bastion.name
}
