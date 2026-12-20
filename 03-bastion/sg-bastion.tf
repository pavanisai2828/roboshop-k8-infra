resource "aws_security_group" "bastion" {
  name        = "${var.project_name}-${var.environment}-bastion-sg"
  description = "Security group for Roboshop bastion host"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value

  tags = {
    Name        = "${var.project_name}-${var.environment}-bastion-sg"
    Environment = var.environment
    Project     = var.project_name
  }
}

# Allow SSH only from your public IP
resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.bastion.id
  cidr_ipv4         = var.ssh_allowed_cidr
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
  description       = "SSH access from authorized public IP"
}

# Allow outbound traffic
resource "aws_vpc_security_group_egress_rule" "all_traffic" {
  security_group_id = aws_security_group.bastion.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
  description       = "Allow outbound traffic"
}

# Allow bastion to access private EKS API
resource "aws_vpc_security_group_ingress_rule" "eks_api_from_bastion" {
  security_group_id            = var.eks_cluster_security_group_id
  referenced_security_group_id = aws_security_group.bastion.id
  from_port                    = 443
  to_port                      = 443
  ip_protocol                  = "tcp"
  description                  = "Allow HTTPS from bastion to EKS private API"
}
