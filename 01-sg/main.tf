resource "aws_security_group" "worker_node" {
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    name= "${var.project_name}-${var.environment}-worker-node-sg"
    description = "Security group for EKS worker nodes"
    tags={
        Name="${var.project_name}-${var.environment}-worker-node-sg"
        Environment=var.environment
        Project= var.project_name
    }
}


