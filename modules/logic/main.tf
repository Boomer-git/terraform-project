# App Security Group: allow HTTP from ALB SG only
resource "aws_security_group" "app_sg" {
  name        = "${var.project}-app-sg"
  description = "Allow HTTP from ALB to app"
  vpc_id      = var.vpc_id # placeholder to satisfy HCL; actual VPC is implied via subnets

  # We can't derive vpc_id from subnet IDs directly in a clean way without data lookups.
  # Simpler approach: allow from ALB SG and all egress; AWS will infer VPC by association when attaching to ENI.

  ingress {
    description     = "HTTP from ALB"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [var.alb_sg_id]
  }

  egress {
    description = "All egress"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.project}-app-sg" }
}

# Launch template for app instances
resource "aws_launch_template" "app" {
  name_prefix   = "${var.project}-app-"
  image_id      = var.ami_id
  instance_type = "t3.micro"

  user_data = base64encode(<<-EOF
    #!/bin/bash
    yum -y update
    yum -y install httpd
    systemctl enable httpd
    systemctl start httpd
    echo "<h1>${var.project} - app server</h1>" > /var/www/html/index.html
  EOF
  )

  vpc_security_group_ids = [aws_security_group.app_sg.id]
  # no key pair by default
  tag_specifications {
    resource_type = "instance"
    tags = { Name = "${var.project}-app" }
  }
}

# Auto Scaling Group in private subnets, attached to ALB target group
resource "aws_autoscaling_group" "asg" {
  name                = "${var.project}-asg"
  desired_capacity    = 2
  min_size            = 1
  max_size            = 3
  vpc_zone_identifier = var.private_subnets
  health_check_type   = "ELB"
  target_group_arns   = [var.target_group_arn]

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "${var.project}-app"
    propagate_at_launch = true
  }
}