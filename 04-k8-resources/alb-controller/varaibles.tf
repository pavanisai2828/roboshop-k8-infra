
variable "aws_region" {
  default = "us-east-1"
}

variable "cluster_name" {
  default = "roboshop-dev"
}

variable "environment" {
  default = "dev"
}

variable "project_name" {
  default = "roboshop"
}

variable "oidc_provider_arn" {
  description = "Existing EKS OIDC provider ARN"
  type        = string
  default     = "arn:aws:iam::138086456948:oidc-provider/oidc.eks.us-east-1.amazonaws.com/id/C51CEEBE290E5159751410F820380EDD"
}
