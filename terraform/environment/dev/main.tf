terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region =  var.region

  default_tags {
    tags = {
        Environment = var.env
        project = var.project_name
        ManagedBy = "Terraform"
        Owner = "Devops"
    }
  }
}

locals {
  common_tags = {
    Environment = var.env
    Project = var.project_name
    Managed_By = "Terraform"
  }
}

module "vpc" {
  source = "../../modules/vpc"
  env          = var.env
  cidr_block = var.cidr_block
  availability_zones = var.availability_zones
  public_subnet_cidrs = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  enable_dns_support = true
  enable_dns_hostnames = true
  enable_nat_gateway = true
  single_nat = false
  tags = local.common_tags
}

module "security" {
  source = "../../modules/security"
  env = var.env
  vpc_id = module.vpc.vpc_id
  tags = local.common_tags
}

module "load_balancer" {
  source = "../../modules/loadbalancer"
  env = var.env
  security_group_ids = module.security.alb_security_id
  public_subnet_ids = module.vpc.public_subnet_ids
  vpc_id = module.vpc.vpc_id
  tags = local.common_tags
}

module "ec2" {
  source = "../../modules/compute"
  env = var.env
  key_name = var.key_name
  instance_type = var.instance_type
  security_group_id = module.security.ec2_security_id
  subnet_ids = module.vpc.public_subnet_ids
  target_group_arn = module.load_balancer.target_group_arn
  min_size = var.min_size
  max_size = var.max_size
  desired_capacity = var.desired_capacity
  tags = local.common_tags
}



