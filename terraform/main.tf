provider "aws" {
  region = var.region
}

# -----------------------------
# VPC (use existing from Task 3 if already created)
# -----------------------------
data "aws_vpc" "main" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }
}

# -----------------------------
# Security Group for ALB
# -----------------------------
resource "aws_security_group" "alb_sg" {
  name   = "alb-sg"
  vpc_id = data.aws_vpc.main.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# -----------------------------
# Application Load Balancer
# -----------------------------
resource "aws_lb" "app_alb" {
  name               = "blue-green-alb"
  load_balancer_type = "application"
  subnets            = data.aws_subnets.default.ids
  security_groups   = [aws_security_group.alb_sg.id]
}

# -----------------------------
# Target Groups
# -----------------------------
resource "aws_lb_target_group" "tg_blue" {
  name     = "tg-blue"
  port     = 5000
  protocol = "HTTP"
  vpc_id   = data.aws_vpc.main.id

  health_check {
    path = "/health"
    port = "5000"
  }
}

resource "aws_lb_target_group" "tg_green" {
  name     = "tg-green"
  port     = 5000
  protocol = "HTTP"
  vpc_id   = data.aws_vpc.main.id

  health_check {
    path = "/health"
    port = "5000"
  }
}

# -----------------------------
# ALB Listener (DEFAULT BLUE)
# -----------------------------
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.app_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg_blue.arn
  }
}

# -----------------------------
# Launch Template (ECR Image used in Jenkins)
# -----------------------------
resource "aws_launch_template" "app_lt" {
  name_prefix   = "app-lt"
  image_id      = var.ami_id
  instance_type = "t3.micro"

  user_data = base64encode(<<EOF
#!/bin/bash
docker run -d -p 5000:5000 ${var.ecr_image}
EOF
  )
}

# -----------------------------
# Auto Scaling Group - BLUE
# -----------------------------
resource "aws_autoscaling_group" "asg_blue" {
  vpc_zone_identifier = data.aws_subnets.default.ids

  desired_capacity = 1
  max_size         = 2
  min_size         = 1

  launch_template {
    id      = aws_launch_template.app_lt.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.tg_blue.arn]
}

# -----------------------------
# Auto Scaling Group - GREEN
# -----------------------------
resource "aws_autoscaling_group" "asg_green" {
  vpc_zone_identifier = data.aws_subnets.default.ids

  desired_capacity = 1
  max_size         = 2
  min_size         = 1

  launch_template {
    id      = aws_launch_template.app_lt.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.tg_green.arn]
}

# -----------------------------
# ECR Repository
# -----------------------------
resource "aws_ecr_repository" "myapp_repo" {
  name = "myapp"

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Name = "myapp-repo"
  }
}

# -----------------------------
# ECR Lifecycle Policy
# -----------------------------
resource "aws_ecr_lifecycle_policy" "myapp_policy" {
  repository = aws_ecr_repository.myapp_repo.name

  policy = jsonencode({
    rules = [
      {
        rulePriority = 1
        description  = "Keep last 10 tagged images"
        selection = {
          tagStatus   = "tagged"
          countType   = "imageCountMoreThan"
          countNumber = 10
        }
        action = {
          type = "expire"
        }
      },
      {
        rulePriority = 2
        description  = "Expire untagged images after 7 days"
        selection = {
          tagStatus   = "untagged"
          countType   = "sinceImagePushed"
          countUnit   = "days"
          countNumber = 7
        }
        action = {
          type = "expire"
        }
      }
    ]
  })
}