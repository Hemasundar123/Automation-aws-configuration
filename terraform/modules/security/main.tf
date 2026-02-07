resource "aws_security_group" "anime-security-group-alb" {
    name        = "${var.env}-anime-security-group-alb"
    description = "Security group for anime application in ${var.env} environment"
    vpc_id     =  var.vpc_id

    ingress {
        description = "HTTP access"
        from_port = 80
        to_port   = 80
        protocol = "tcp"
        cidr_blocks = var.allowed_cidrs
    }

    ingress{
        description = "HTTPS access"
        from_port = 443
        to_port   = 443
        protocol = "tcp"
        cidr_blocks = var.allowed_cidrs
    }

    egress {
        description = "Allow all outbound traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = merge(
        var.tags,{
            Name = "${var.env}-anime-security-group"
        }
    )

    lifecycle {
      create_before_destroy = true
    }
}

resource "aws_security_group" "anime-security-group-ec2" {
    name        = "${var.env}-anime-security-group-ec2"
    description = "Security group for anime EC2 instances in ${var.env} environment"
    vpc_id     =  var.vpc_id

    ingress {
        description = "Allow HTTP from ALB"
        from_port = 80
        to_port   = 80
        protocol = "tcp"
        security_groups = [aws_security_group.anime-security-group-alb.id]
    }

    ingress {
        description = "Allow SSH access"
        from_port = 22
        to_port   = 22
        protocol = "tcp"
        cidr_blocks = var.allowed_cidrs
    }

    egress {
        description = "Allow all outbound traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = merge(
        var.tags,{
            Name = "${var.env}-anime-security-group-ec2"
        }
    )

    lifecycle {
      create_before_destroy = true
    }
}