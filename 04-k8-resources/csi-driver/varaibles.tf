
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
}
