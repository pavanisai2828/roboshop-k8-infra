terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }

    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.0"
    }
  }

  backend "s3" {
    bucket       = "k8s-roboshop"
    key          = "roboshop/dev/04-k8-resources/alb-controller/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}