resource "aws_eks_node_group" "main" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "${var.cluster_name}-ng"
  node_role_arn   = aws_iam_role.worker_node_role.arn
  subnet_ids = split(",", data.aws_ssm_parameter.private_subnet_ids.value)
  instance_types = ["t3.medium"]
  scaling_config {
    desired_size = 2
    min_size     = 2
    max_size     = 3
  }
  depends_on = [
    aws_iam_role_policy_attachment.worker_node_cni_policy
  ]
}