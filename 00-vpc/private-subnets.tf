resource "aws_subnet" "private" {
    count= length(var.private_subnet_cidrs)
    vpc_id=aws_vpc.main.id
    cidr_block = var.private_subnet_cidrs[count.index]
    availability_zone = var.availability_zones[count.index]
    map_public_ip_on_launch = false
    
    tags={
        Name="${var.project_name}-${var.environment}-private-${count.index+1}"
        "kubernetes.io/role/internal-elb" = "1"
    }
}