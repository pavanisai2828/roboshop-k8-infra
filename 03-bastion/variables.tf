
variable "aws_region" {
  default = "us-east-1"
}

variable "project_name" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "ami_id" {
  default = "ami-0055977a6e828a4f4"
}

variable "ssh_allowed_cidr" {
  description = "Your public IP allowed to SSH into bastion"
  default     = "122.183.36.80/32"
}

variable "bastion_subnet_id" {
  description = "Public subnet where bastion will be launched"
  default     = "subnet-0da0fc3359e3e8593"
}

variable "eks_cluster_security_group_id" {
  description = "EKS cluster security group ID"
  default     = "sg-0b8e0543cb21ef1fb"
}
