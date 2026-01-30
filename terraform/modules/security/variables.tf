variable "env" {
  description = "Environment name"
  type        = string
  default = "dev"
}

variable "vpc_id" {
  description = "VPC ID where security groups will be created"
  type        = string
  default = "vpc-0e927a5cd1073c526"
}

variable "allowed_cidrs" {
  description = "List of CIDR blocks allowed to access the ALB"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "tags" {
  description = "Common tags"
  type = map(string)
  default = {}
}

