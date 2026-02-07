resource "aws_lb" "anime_lb" {
  name               = "${var.env}-anime-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.security_group_ids]
  subnets           =  var.public_subnet_ids

  enable_deletion_protection = false
  enable_http2 = true
  enable_cross_zone_load_balancing = true

  tags = merge(
    var.tags,
    {
      Name = "${var.env}-anime-lb"
    }
  )
}

resource "aws_lb_target_group" "name" {
  name = "${var.env}-anime-tg"
  port = 80
  protocol = "HTTP"
  vpc_id = var.vpc_id

  health_check {
    enabled = true
    healthy_threshold = var.healthy_threshold
    unhealthy_threshold = var.unhealthy_threshold
    timeout = var.health_check_timeout
    interval = var.health_check_interval
    path = var.health_check_path
    protocol = "HTTP"
    matcher = "200-299"
  }

  deregistration_delay = 30

  stickiness {
    type = "lb_cookie"
    cookie_duration = 86400
    enabled = true
  }

  tags = merge(
    var.tags,
    {
      Name = "${var.env}-anime-tg"
    }
  )
}

resource "aws_lb_listener" "http_listener" {
  load_balancer_arn = aws_lb.anime_lb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.name.arn
  }

  tags = merge(
    var.tags,
    {
      Name = "${var.env}-anime-http-listener"
    }
  )
}
