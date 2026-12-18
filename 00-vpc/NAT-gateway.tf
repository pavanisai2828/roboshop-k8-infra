#elastic_ip
resource "aws_eip" "main" {
    domain = "vpc"
    tags = {
    Name        = "${var.project_name}-${var.environment}-nat-eip"
    Environment = var.environment
    Project     = var.project_name
  }
  
}