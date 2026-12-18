variable "aws_region" {
    description= "AWS region"
    type= string
}

variable "project_name" {
    description = "project name"
    type = string
  
}

variable "environment" {
    description = "project environment"
    type = string
  
}

variable "vpc_cidr" {
    description = "vpc CIDR block"
    type = string
  
}

variable "availability_zones" {
    description = "Availability zones"
    type= list(string)

}

