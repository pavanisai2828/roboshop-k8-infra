
provider "aws" {
  region = var.aws_region
}

data "aws_iam_openid_connect_provider" "eks" {
  arn = var.oidc_provider_arn
}

locals {
  oidc_provider = replace(
    data.aws_iam_openid_connect_provider.eks.url,
    "https://",
    ""
  )
}

# Fetch EKS cluster connection details
data "aws_eks_cluster" "eks" {
  name = var.cluster_name
}

# Get temporary authentication token
data "aws_eks_cluster_auth" "eks" {
  name = var.cluster_name
}

# Connect Terraform Helm provider to EKS
provider "helm" {
  kubernetes = {
    host                   = data.aws_eks_cluster.eks.endpoint
    cluster_ca_certificate = base64decode(
      data.aws_eks_cluster.eks.certificate_authority[0].data
    )
    token = data.aws_eks_cluster_auth.eks.token
  }
}
