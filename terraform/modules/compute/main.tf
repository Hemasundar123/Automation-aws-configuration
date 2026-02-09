data "aws_ami" "anime_ec2" {
  most_recent = true

  owners = ["099720109477"] 

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}


data "aws_key_pair" "anime_ec2_key_pair" {
  key_name = var.key_name
}

resource "aws_launch_template" "anime-launch" {
  name = "${var.env}-anime-ec2-launch-template"
  image_id = data.aws_ami.anime_ec2.id
  instance_type = var.instance_type
  key_name = data.aws_key_pair.anime_ec2_key_pair.key_name
  
  iam_instance_profile {
    name = var.instance_profile_name
  }
  vpc_security_group_ids = [var.security_group_id]
  
   block_device_mappings {
     device_name = "/dev/xvda"

     ebs{
        volume_size = 20
        volume_type = "gp3"
        iops = 3000
        throughput = 125
        delete_on_termination = true
        encrypted = true
     }
   }

   metadata_options {
     http_endpoint = "enabled"
     http_tokens = "required"
     http_put_response_hop_limit = 1
   }

   monitoring {
     enabled = true
   }

   lifecycle {
     create_before_destroy = true
   }

   tags = merge(
     {
       Name = "anime-ec2-instance"
     },
     var.tags
   )
}

resource "aws_autoscaling_group" "anime-autoscaling" {
  name = "${var.env}-anime-autoscaling-group"
  vpc_zone_identifier = var.subnet_ids
  target_group_arns = [var.target_group_arn]
  health_check_type = "ELB"
  health_check_grace_period = 300

  min_size = var.min_size
  max_size = var.max_size
  desired_capacity = var.desired_capacity

  launch_template {
    id = aws_launch_template.anime-launch.id
    version = "$Latest"
  }

  enabled_metrics = [
    "GroupDesiredCapacity",
    "GroupInServiceInstances",
    "GroupMaxSize",
    "GroupMinSize",
    "GroupPendingInstances",
    "GroupStandbyInstances",
    "GroupTerminatingInstances",
    "GroupTotalInstances"
  ]

  tag{
    key = "Name"
    value = "${var.env}-anime-autoscaling-group"
    propagate_at_launch = true
  }

  lifecycle {
    create_before_destroy = true
    ignore_changes = [desired_capacity]
  }
}

resource "aws_autoscaling_policy" "auto-policy" {
  name = "${var.env}-anime-autoscaling-policy"
  scaling_adjustment = 1
  adjustment_type = "ChangeInCapacity"
  cooldown = 300
  autoscaling_group_name = aws_autoscaling_group.anime-autoscaling.name
}

resource "aws_cloudwatch_metric_alarm" "anime-cloudwatch-alarm-high-cpu" {
  alarm_name = "${var.env}-anime-cpu-utilization-high-alarm"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods = 2
  metric_name = "CPUUtilization"
  namespace = "AWS/EC2"
  period = 300
  statistic = "Average"
  threshold = 80

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.anime-autoscaling.name
  }

  alarm_actions = [aws_autoscaling_policy.auto-policy.arn]
  
}

resource "aws_cloudwatch_metric_alarm" "anime-cloudwatch-alarm-low-cpu" {
  alarm_name = "${var.env}-anime-cpu-utilization-low-alarm"
  comparison_operator = "LessThanThreshold"
  evaluation_periods = 2
  metric_name = "CPUUtilization"
  namespace = "AWS/EC2"
  period = 300
  statistic = "Average"
  threshold = 20

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.anime-autoscaling.name
  }

  alarm_actions = [aws_autoscaling_policy.auto-policy.arn]
  
}