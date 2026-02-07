output "alb_security_id" {
  description = "ID of the ALB"
  value = aws_security_group.anime-security-group-alb.id
}

output "ec2_security_id" {
  description = "ID of the EC2"
  value = aws_security_group.anime-security-group-ec2.id
}
