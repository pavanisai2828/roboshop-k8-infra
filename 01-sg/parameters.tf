resource "aws_ssm_parameter" "worker_node_sg_id" {
  name        = "/${var.project_name}/${var.environment}/worker_node_sg_id"
  description = "EKS worker node Security Group ID"
  type        = "String"
  value       = aws_security_group.worker_node.id
}