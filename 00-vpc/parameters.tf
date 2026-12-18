resource "aws_ssm_parameter" "vpc_id" {
    name="${var.project_name}/${var.environment}/vpc_id"
    description = "VPC ID for Roboshop"
    type="String"
    value=aws_vpc.main.id

    tags = {
        Name= "VPC ID for Roboshop"
        Environment= var.environment
        Project=var.project_name
    }
  
}

resource "aws_ssm_parameter" "vpc_cidr" {
    name="${var.project_name}/${var.environment}/vpc_cidr"
    description = "VPC CIDR for Roboshop"
    type="String"
    value=aws_vpc.main.cidr_block

    tags = {
        Name= "VPC CIDR for Roboshop"
        Environment= var.environment
        Project=var.project_name
    }
  

  
}