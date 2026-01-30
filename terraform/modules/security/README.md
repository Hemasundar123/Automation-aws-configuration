# Security Module

This Terraform module is responsible for managing **Security Groups** for the AWS infrastructure.

It defines security rules for:

- Application Load Balancer (ALB)
- EC2 Instances

The goal is to ensure secure and controlled network access.

---

## 📌 Resources Managed

This module creates and manages the following security groups:

### 1. Load Balancer Security Group

Allows public internet traffic to the Load Balancer.

**Inbound Rules:**
- HTTP  (Port 80)  → From Anywhere (0.0.0.0/0)
- HTTPS (Port 443) → From Anywhere (0.0.0.0/0)

**Outbound Rules:**
- All traffic → Allowed

---

### 2. EC2 Security Group

Allows traffic only from trusted sources.

**Inbound Rules:**
- SSH   (Port 22)  → From Admin / Bastion / Trusted IP
- HTTP  (Port 80)  → From Load Balancer Security Group
- HTTPS (Port 443) → From Load Balancer Security Group

**Outbound Rules:**
- All traffic → Allowed

---


