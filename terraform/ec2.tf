########################################################
# Kubernetes Master (PRIVATE)
########################################################
resource "aws_instance" "master" {
  ami           = var.ami_id
  instance_type = var.instance_type_master
  subnet_id     = aws_subnet.private[0].id
  key_name      = var.key_name

  # Security group for k8s nodes
  vpc_security_group_ids = [aws_security_group.nodes_sg.id]

  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = false

  # Root volume (important for Kubernetes)
  root_block_device {
    volume_size = 30
    volume_type = "gp3"
  }

  tags = merge(local.tags, {
    Name = "k8s-master"
    Role = "master"
  })
}

########################################################
# Kubernetes Workers (PRIVATE)
########################################################
resource "aws_instance" "worker" {
  count         = var.worker_count
  ami           = var.ami_id
  instance_type = var.instance_type_worker
  subnet_id     = aws_subnet.private[count.index % length(aws_subnet.private)].id
  key_name      = var.key_name

  # Security group for k8s nodes
  vpc_security_group_ids = [aws_security_group.nodes_sg.id]

  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = false

  # Root volume (important for Kubernetes)
  root_block_device {
    volume_size = 30
    volume_type = "gp3"
  }

  tags = merge(local.tags, {
    Name = "k8s-worker-${count.index + 1}"
    Role = "worker"
  })
}
