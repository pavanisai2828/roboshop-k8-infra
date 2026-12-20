
# Register bastion IAM role with EKS
resource "aws_eks_access_entry" "bastion" {
  cluster_name  = "roboshop-dev"
  principal_arn = aws_iam_role.bastion.arn
  type          = "STANDARD"
}

# Grant Kubernetes administrator permissions to bastion

resource "aws_eks_access_policy_association" "bastion_admin" {
  cluster_name  = "roboshop-dev"
  principal_arn = aws_iam_role.bastion.arn

  policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }

  depends_on = [
    aws_eks_access_entry.bastion
  ]
}
