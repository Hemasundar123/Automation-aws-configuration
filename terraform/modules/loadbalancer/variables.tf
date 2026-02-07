variable "env" {
  default = "dev"
  type = string
}

variable "security_group_ids" {
  description = "List of security group IDs to associate with the load balancer"
  type        = string
  default = ""
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs for the load balancer"
  type        = list(string)
  default     = ["subnet-0335364a8112bf3a6","subnet-06f6a3ad13acc2c7d"]
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "vpc_id" {
  description = "vpc"
  type = string
  default = "vpc-082af3b2f093eda9f"
}

variable "health_check_path" {
  description = "Path for health check"
  type        = string
  default     = "/"
}

variable "health_check_interval" {
  description = "Health check interval in sec"
  type = number
  default = 30
}

variable "healthy_threshold" {
  description = "health threshold"
  type = number
  default = 2
}

variable "unhealthy_threshold" {
  description = "unhealthy threshold"
  type = number
  default = 2
}

variable "health_check_timeout" {
  description = "Health check timeout in sec"
  type = number
  default = 5
}
