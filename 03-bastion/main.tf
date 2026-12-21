
resource "aws_instance" "bastion" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.bastion_subnet_id
  vpc_security_group_ids      = [aws_security_group.bastion.id]
  user_data                   = file("${path.module}/user_data.sh")
  user_data_replace_on_change = true
  lifecycle {
    ignore_changes = [user_data]
  }
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.bastion.name
  root_block_device {
    volume_size = 20
    volume_type = "gp3"

    tags = {
      Name = "${var.project_name}-${var.environment}-bastion-root-volume"
    }
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-bastion"
    Environment = var.environment
    Project     = var.project_name
  }
}
