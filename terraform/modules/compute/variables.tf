variable "env" {
  type = string
  description = "Environment name"
  default = "dev"
}

variable "key_name" {
  type = string
  description = "Name of the EC2 key pair to use for instances"
  default = "Pikachu"
}

variable "instance_type" {
  type = string
  description = "EC2 instance type for the autoscaling group"
  default = "t3.micro"
}

variable "instance_profile_name" {
  type = string
  description = "Name of the IAM instance profile to use for EC2 instances"
  default = ""
}

variable "security_group_id" {
  type = string
  description = "ID of the security group to use for EC2 instances"
  default = "sg-0858055cdfad421b4"
}

variable "subnet_ids" {
  type = list(string)
  description = "List of subnet IDs to use for EC2 instances"
  default = ["subnet-0ea0697a5e44b865d","subnet-0afda8613ca131c7d"]
}

variable "target_group_arn" {
  type = string
  description = "ARN of the target group to use for load balancing"
  default = ""
}

variable "min_size" {
  type = number
  default = 2
  description = "Minimum number of instances in the autoscaling group"
}

variable "max_size" {
  type = number
  default = 6
  description = "Maximum number of instances in the autoscaling group"
}

variable "desired_capacity" {
  type = number
  default = 2
  description = "Desired number of instances in the autoscaling group"
}

variable "tags" {
  type = map(string)
  description = "Additional tags to apply to resources"
  default = {}
}