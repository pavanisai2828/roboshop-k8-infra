
terraform {
  backend "s3" {
    bucket       = "k8s-roboshop"
    key          = "roboshop/dev/02-eks/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
