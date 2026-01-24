########################################################
# Outputs
########################################################

# Master private IP
output "master_private_ip" {
  description = "Private IP of the Kubernetes master node"
  value       = aws_instance.master.private_ip
}

# Worker private IPs
output "worker_private_ips" {
  description = "Private IPs of the Kubernetes worker nodes"
  value       = [for w in aws_instance.worker : w.private_ip]
}

# Bastion public IP (so you can SSH via Ansible)
output "bastion_public_ip" {
  description = "Public IP of the Bastion host"
  value       = aws_instance.bastion.public_ip
}

# ECR repository URLs
output "ecr_frontend_url" {
  description = "URL of the frontend ECR repository"
  value       = aws_ecr_repository.frontend.repository_url
}

output "ecr_backend_url" {
  description = "URL of the backend ECR repository"
  value       = aws_ecr_repository.backend.repository_url
}


