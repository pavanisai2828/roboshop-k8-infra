resource "aws_eks_cluster" "main" {
  name= var.cluster_name
  version = var.kubernetes_version
  role_arn = aws_iam_role.eks_cluster_role.arn
  vpc_config {
    subnet_ids = split(",",data.aws_ssm_parameter.private_subnet_ids.value)

  }
  depends_on = [ 
    aws_iam_role_policy_attachment.eks_cluster_policy

   ]
    tags = {
    Name        = var.cluster_name
    Environment = var.environment
    Project     = var.project_name
  }
}
