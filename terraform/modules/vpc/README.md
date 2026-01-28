# VPC Terraform Module

This module creates a **highly configurable AWS VPC** with support for:

- Public and private subnets
- Internet Gateway (IGW)
- NAT Gateway (single or multi-AZ)
- Route tables and associations
- VPC Flow Logs stored in S3
- IAM role and policy for flow logs

The module is designed to be reusable across **dev and production** environments.

---

## Architecture Overview

- One VPC with a configurable CIDR block
- Multiple public and private subnets
- Public subnets route traffic via an Internet Gateway
- Private subnets route outbound traffic via NAT Gateway
- Optional single NAT Gateway or one NAT per AZ
- VPC Flow Logs enabled and stored in S3

