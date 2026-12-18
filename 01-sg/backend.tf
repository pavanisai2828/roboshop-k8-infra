
terraform {
  backend "s3" {
    bucket       = "k8s-roboshop"
    key          = "roboshop/dev/01-sg/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
