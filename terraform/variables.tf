########################################################
# Project Info
########################################################
variable "project_name" {
  type    = string
  default = "primus-capstone" # Your project name
}

variable "aws_region" {
  type    = string
  default = "eu-north-1" # AWS region
}

########################################################
# VPC & Subnets
########################################################
variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16" # Main VPC CIDR
}

variable "azs" {
  type    = list(string)
  default = ["eu-north-1a", "eu-north-1b"] # Availability Zones
}

# Public subnet for Bastion host
variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.4.0/24"]
}

# Private subnets for master & workers
variable "private_subnet_cidrs" {
  type    = list(string)
  default = ["10.0.2.0/24", "10.0.3.0/24"] # Master + 2 workers
}

########################################################
# EC2 Key & SSH Access
########################################################
variable "key_name" {
  description = "EC2 SSH key pair name"
  type        = string
  default     = "primus-capstone-key-696923547072"
}

variable "allowed_ssh_cidr" {
  description = "ssh for SSH to Bastion"
  type        = string
  default     = "129.0.78.242/32"
}

########################################################
# EC2 Instances
########################################################
variable "ami_id" {
  description = "Ubuntu 22.04 AMI ID"
  type        = string
  default     = "ami-0fa91bc90632c73c9" # Ubuntu 22.04 EU-North-1
}

variable "instance_type_master" {
  description = "EC2 instance type for K8s master"
  type        = string
  default     = "t3.small"
}

variable "instance_type_worker" {
  description = "EC2 instance type for K8s workers"
  type        = string
  default     = "t3.micro"
}

variable "worker_count" {
  description = "Number of K8s worker nodes"
  type        = number
  default     = 2 # Exactly 2 workers
}

