resource "aws_vpc_security_group_egress_rule" "worker_node_all_traffic" {
    security_group_id = aws_security_group.worker_node.id
    cidr_ipv4 = "0.0.0.0/0"
    ip_protocol = "-1"
    description = "Allow all outbound traffic"
  
}

resource "aws_vpc_security_group_ingress_rule" "worker_node_from_self" {
    security_group_id = aws_security_group.worker_node.id
    referenced_security_group_id = aws_security_group.worker_node.id
    ip_protocol = "-1"
    description = "Allow communication between worker nodes"
  
}