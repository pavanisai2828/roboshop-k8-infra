#elastic_ip
resource "aws_eip" "nat" {
    domain = "vpc"
    tags = {
    Name        = "${var.project_name}-${var.environment}-nat-eip"
    Environment = var.environment
    Project     = var.project_name
  }
  
}

resource "aws_nat_gateway" "main" {
    allocation_id = aws_eip.nat.id
    subnet_id = aws_subnet.public[0].id
      tags = {
        Name        = "${var.project_name}-${var.environment}-nat"
        Environment = var.environment
        Project     = var.project_name
  }
  depends_on = [aws_internet_gateway.main]
  
}