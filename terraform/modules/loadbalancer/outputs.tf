output "load_balancer_arn" {
  description = "ARN of the load balancer"
  value       = aws_lb.anime_lb.arn
}

output "target_group_arn" {
  description = "ARN of target group"
  value = aws_lb_target_group.name
}

