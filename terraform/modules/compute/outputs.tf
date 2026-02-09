output "autoscaling_group_id" {
  description = "ID of autoscaling-group"
  value = aws_autoscaling_group.anime-autoscaling.id
}

output "launch_template_id" {
  description = "ID of template"
  value = aws_launch_template.anime-launch.id
}