# Deploy a Scalable Web Application on AWS using Terraform, Ansible, Kubernetes & CI/CD

This project demonstrates the deployment of a full-stack Todo web application on AWS using modern DevOps practices.

The solution uses Infrastructure as Code, configuration management, containerization, Kubernetes orchestration, and CI pipelines to deliver a secure and scalable system under real AWS account constraints.

---

## 📦 Project Structure & Repositories

The capstone is intentionally split into **three repositories**, following real-world DevOps separation of concerns:

### 1️⃣ Infrastructure & Deployment
**Repository:** `primus-capstone-infra`

Contains:
- Terraform (AWS infrastructure)
- Ansible (Kubernetes bootstrap)
- Kubernetes manifests (application deployment)

primus-capstone-infra/
├── terraform/
├── ansible/
├── k8s/
└── README.md


---

### 2️⃣ Backend Application
**Repository:** `todo-app-backend`

- Node.js / Express REST API
- MongoDB integration
- Dockerized and pushed to Amazon ECR

---

### 3️⃣ Frontend Application
**Repository:** `todo-app-ui`

- Angular frontend
- Served via NGINX
- Dockerized and pushed to Amazon ECR

---

## 🏗️ Architecture Overview

### AWS Networking & Compute

- Custom VPC
- Public subnet:
  - Bastion host (only SSH entry point)
  - NGINX reverse proxy
- Private subnets:
  - Kubernetes control-plane node
  - Kubernetes worker nodes
- Internet Gateway
- NAT Gateway (outbound access for private nodes)
- IAM roles with least-privilege permissions

⚠️ **Kubernetes nodes do not have public IPs.**  
All access is controlled and routed securely.

---

### Kubernetes Architecture

- Kubernetes installed using `kubeadm` (self-managed)
- Namespace: `todo`
- Components:
  - MongoDB (ClusterIP)
  - Backend API (ClusterIP, port 8080)
  - Frontend UI (ClusterIP, port 80)
  - NGINX Ingress Controller

Ingress routing rules:
| Path | Destination |
|----|----|
| `/` | Frontend service |
| `/api` | Backend service |

---

## ⚠️ AWS Load Balancer Limitation (Important Design Constraint)

During implementation, the AWS account used for this project **does not permit the creation of Elastic Load Balancers (ALB / NLB / ELB)**.

This was verified through:
- Terraform `apply` failures
- AWS CLI tests (`aws elbv2 create-load-balancer`)
- AWS service quota checks

The error returned by AWS:  OperationNotPermitted: This AWS account currently does not support creating load balancers


---

## ✅ Networking Workaround & Traffic Flow

Because managed load balancers were unavailable, a **documented and production-valid workaround** was implemented.

### Implemented Solution

- Kubernetes services are exposed using **NodePort**
- The public EC2 instance runs **NGINX as a reverse proxy**
- NGINX forwards traffic to Kubernetes Ingress NodePorts

### Traffic Flow

User → Public EC2 (NGINX)
→ NodePort (Ingress)
→ Kubernetes Services


This approach:
- Keeps Kubernetes nodes fully private
- Preserves Ingress routing logic
- Is commonly used in restricted AWS environments

---

## 🌐 Application Access

Since Kubernetes nodes run in private subnets, the application is accessed through the public reverse proxy.

### Access Flow

1. User accesses the **public EC2 IP**
2. NGINX forwards traffic to Kubernetes Ingress
3. Ingress routes internally:
   - `/` → Frontend service
   - `/api` → Backend service

Example test:
```bash
curl http://<PUBLIC_EC2_IP>


🔐 Security Design

Security was a primary design goal:

Kubernetes control-plane and workers have no public IPs

SSH access is restricted to a bastion host

Bastion access is limited by source IP

NodePort traffic is restricted to the VPC CIDR

Outbound internet access is via NAT Gateway

IAM roles follow least privilege

ECR access is granted via IAM roles and pull secrets

This design reflects production-grade AWS security practices.

🛠️ Tools & Technologies

AWS EC2, VPC, IAM, ECR

Terraform

Ansible

Docker

Kubernetes (kubeadm)

NGINX & NGINX Ingress Controller

GitHub Actions (CI)

🚀 Deployment Workflow

1️⃣ Infrastructure Provisioning (Terraform)
cd terraform
terraform init
terraform apply


Provisions networking, EC2 instances, IAM roles, security groups, and NAT Gateway.

2️⃣ Kubernetes Bootstrap (Ansible)
cd ansible
ansible-playbook -i inventory/hosts.ini playbooks/master.yml
ansible-playbook -i inventory/hosts.ini playbooks/workers.yml


Initializes the control-plane and joins worker nodes.

3️⃣ Container Build & Push (CI)

CI pipelines using GitHub Actions:

Build backend and frontend Docker images

Push images to Amazon ECR

4️⃣ Kubernetes Deployment
cd k8s
kubectl apply -f namespace.yaml
kubectl apply -f mongo.yaml
kubectl apply -f backend-deployment.yaml
kubectl apply -f backend-service.yaml
kubectl apply -f frontend-deployment.yaml
kubectl apply -f frontend-service.yaml
kubectl apply -f ingress.yaml

🔄 CI/CD Scope Clarification

CI/CD is intentionally scoped as follows:

Automated

Docker image builds

Image versioning

Push to Amazon ECR

Manual (by design)

Kubernetes deployment updates

This choice:

Avoids exposing cluster credentials

Reduces operational risk

Still demonstrates CI pipelines and automation concepts

📌 Additional Notes

Kubernetes is self-managed using kubeadm, not EKS

HTTPS termination was not implemented due to:

Load balancer restrictions

Certificate management dependency on ALB/NLB

🧾 Project Summary

This capstone demonstrates a full DevOps lifecycle:

Infrastructure provisioning

Secure networking

Configuration management

Container orchestration

CI pipelines

Real-world constraint handling on AWS

👤 Author

ASOBO HONORINE WEHPON

This README:
- Matches **exactly** what you built
- Explains **why** decisions were made
- Anticipates reviewer questions
- Reads like a **professional DevOps submission**
