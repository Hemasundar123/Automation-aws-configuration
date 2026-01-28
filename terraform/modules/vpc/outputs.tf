output "vpc_id" {
  value = aws_vpc.anime_vpc.id
  description = "vpc-id"
}

output "vpc_cidr" {
  value = var.cidr_block
  description = "vpc-cidr-block"
}

output "public_subnet_ids" {
  value = aws_subnet.public_subnet[*].id
  description = "List of public subnet IDs"
}

output "private_subnet_ids" {
  value = aws_subnet.private_subnet[*].id
  description = "List of private subnet IDs"
}

output "nat_gateway_ids" {
  value = aws_nat_gateway.nat_gateway[*].id
  description = "List of NAT Gateway IDs"
}

output "aws_internet_gateway" {
  value = aws_internet_gateway.anime_internet_gateway.id
  description = "Internet Gateway ID"
}

output "availability_zones" {
  value = var.availability_zones
  description = "Availbility Zones"
}