resource "aws_ssm_parameter" "vpc_id" {
    name="/${var.project_name}/${var.environment}/vpc_id"
    description = "VPC ID for Roboshop"
    type="String"
    value=aws_vpc.main.id

    tags = {
        Name= "VPC ID for Roboshop"
        Environment= var.environment
        Project=var.project_name
    }
  
}

resource "aws_ssm_parameter" "vpc_cidr_id" {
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

resource "aws_ssm_parameter" "public_subnet_ids" {
    name="/${var.project_name}/${var.environment}/public_subnet_ids"
    description = "Public subnet ID"
    type="StringList"
    value=join(",",aws_subnet.public[*].id)
  

  
}

resource "aws_ssm_parameter" "private_subnet_ids" {
  name        = "/${var.project_name}/${var.environment}/private_subnet_ids"
  description = "Private subnet IDs"
  type        = "StringList"
  value       = join(",", aws_subnet.private[*].id)
}

resource "aws_ssm_parameter" "internet_gateway_id" {
  name        = "/${var.project_name}/${var.environment}/internet_gateway_id"
  description = "internet gateway id"
  type        = "String"
  value       = aws_internet_gateway.main.id
}

resource "aws_ssm_parameter" "elastic_ip_id" {
  name        = "/${var.project_name}/${var.environment}/elastic_ip_id"
  description = "elastic ip id"
  type        = "String"
  value       = aws_eip.nat.id
}

resource "aws_ssm_parameter" "nat_gateway_id" {
  name        = "/${var.project_name}/${var.environment}/nat_gateway_id"
  description = "nat_gateway_id"
  type        = "String"
  value       = aws_nat_gateway.main.id
}
