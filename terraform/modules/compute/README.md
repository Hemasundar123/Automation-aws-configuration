# Compute Module (EC2 Auto Scaling with Launch Template)

This Terraform module provisions scalable EC2 infrastructure using AWS Launch Templates and Auto Scaling Groups. It deploys Ubuntu-based EC2 instances behind a load balancer and automatically adjusts capacity based on CPU utilization.

---

## 📌 Features

- Uses latest Ubuntu 22.04 LTS AMI
- Launch Template for standardized EC2 configuration
- Auto Scaling Group for high availability
- Application Load Balancer integration
- Encrypted EBS root volume (gp3)
- CloudWatch alarms for CPU-based scaling
- IAM instance profile support
- Instance monitoring enabled
- IMDSv2 metadata protection


