variable "env" {
  description = "Environment name"
  type = string
  default = "dev"
}

variable "project_name" {
  description = "Project name"
  type = string
  default = "my-terraform-aws-infrastructure"
}

variable "cidr_block" {
  description = "CIDR block for the VPC"
  type = string
}

variable "availability_zones" {
  description = "List of availability zones"
  type = list(string)
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets"
  type = list(string)
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "min_size" {
  description = "Minimum number of instances"
  type        = number
}

variable "max_size" {
  description = "Maximum number of instances"
  type        = number
}

variable "desired_capacity" {
  description = "Desired number of instances"
  type        = number
}

variable "key_name" {
  description = "SSH key pair name"
  type        = string
}

variable "region" {
  description = "region"
  type = string
}

