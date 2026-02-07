# Load Balancer Module

This Terraform module is responsible for creating and managing an
**Application Load Balancer (ALB)** and its related components.

It provides high availability and distributes incoming traffic
across EC2 instances.

---

## 📌 Resources Managed

This module creates the following AWS resources:

### 1. Application Load Balancer (ALB)

- Internet-facing Load Balancer
- Handles HTTP/HTTPS traffic
- Distributes requests to healthy targets

---

### 2. Target Group

Routes traffic from the ALB to EC2 instances.

**Configuration:**
- Protocol: HTTP
- Port: 80
- Target Type: Instance
- Health Check Enabled

---

### 3. Load Balancer Security Group

Controls inbound and outbound traffic for the ALB.

**Inbound Rules:**
- HTTP  (Port 80)  → From Anywhere (0.0.0.0/0)

**Outbound Rules:**
- All traffic → Allowed

---

### 4. Listener

Listens for incoming traffic and forwards it to the target group.

**Configuration:**
- Protocol: HTTP
- Port: 80
- Default Action: Forward to Target Group

---

### 5. Health Check

Monitors the status of EC2 instances.

**Health Check Settings:**
- Protocol: HTTP
- Path: `/`
- Port: `traffic-port`
- Interval: 30 seconds
- Timeout: 5 seconds
- Healthy Threshold: 3
- Unhealthy Threshold: 3

---


