variable "cidr_block" {
  type = string
  description = "CIDR Blocks"
  default = "10.0.0.0/16"
}

variable "availability_zones" {
  type = list(string)
  description = "Availability Zones"
  default = [ "ap-south-1a","ap-south-1b" ]
}

variable "public_subnet_cidrs" {
  type = list(string)
  description = "Public Subnet CIDR Blocks"
  default = [ "10.0.1.0/24","10.0.2.0/24" ]
}

variable "private_subnet_cidrs" {
  type = list(string)
  description = "Private Subnet CIDR Blocks"
  default = [ "10.0.11.0/24","10.0.12.0/24" ]
}

variable "enable_dns_support" {
  type    = bool
  default = true
  description = "A boolean flag to enable/disable DNS support in the VPC."
}

variable "enable_dns_hostnames" {
  type    = bool
  default = true
  description = "A boolean flag to enable/disable DNS hostnames in the VPC."
}

variable "enable_nat_gateway" {
  type    = bool
  default = true
  description = "Enable NAT Gateway"
}

variable "single_nat" {
  type    = bool
  default = false
  description = "Use a single NAT Gateway"
}


variable "tags" {
  type = map(string)
  description = "tags"
  default={}
}

variable "env" {
  type = string
  description = "Environment name"
  default = "dev"
}