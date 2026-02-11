region = "ap-south-1"
project_name = "my-terraform-aws-infrastructure"
env  = "dev"

cidr_block = "10.0.0.0/16"
availability_zones   = ["ap-south-1a", "ap-south-1b"]
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]

instance_type    = "t3.micro"
min_size         = 2
max_size         = 4
desired_capacity = 2

key_name = "Pikachu"
