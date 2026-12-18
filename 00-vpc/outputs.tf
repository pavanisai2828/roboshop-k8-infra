output "vpc_id" {
    description = "VPC ID"
    value = aws_vpc.main.id
  
}

output "vpc_cidr" {
    description = "VPC CIDR"
    value = aws_vpc.main.cidr_block
  
}

output "public_subnets" {
    value = aws_subnet.public[*].id
  
}

output "private_subnets" {
    value= aws_subnet.private[*].id
  
}

output "internet_gateway_id" {
    value= aws_internet_gateway.main.id
  
}

output "elastic_ip_id" {
    value = aws_eip.nat.id
    
}
output "nat_gateway_id" {
  description = "NAT Gateway ID"
  value       = aws_nat_gateway.main.id
}

output "public_route_table_id" {
  value = aws_route_table.public.id
}

output "private_route_table_id" {
  value = aws_route_table.private.id
}