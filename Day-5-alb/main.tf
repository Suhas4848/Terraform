data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
  filter {
    name   = "default-for-az"
    values = ["true"]
  }
}


resource "aws_security_group" "sg" {
  name        = "alb_sg"
  description = "alb_sg"
  vpc_id      = data.aws_vpc.default.id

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
  tags = {
    Name = "alb_sg"
  }
}

resource "aws_lb_target_group" "tg" {
  name     = "tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = data.aws_vpc.default.id

  health_check {
    path = "/"
  }
}

resource "aws_alb" "alb" {
  name               = "alb"
  load_balancer_type = "application"
  internal           = false
  security_groups    = [aws_security_group.sg.id]
  subnets            = data.aws_subnets.default.ids
}

resource "aws_lb_listener" "listener" {
  load_balancer_arn = aws_alb.alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
}

resource "aws_launch_template" "lt" {
  name_prefix            = "web-template"
  image_id               = "ami-03db9d0d2480429f1"
  instance_type          = "t3.micro"
  key_name               = "ubantu"
  vpc_security_group_ids = [aws_security_group.sg.id]

  user_data = filebase64("E:/Terraform/Day-5-alb/user_data.sh")

  tags = {
    Name = "web-server"
  }
}

resource "aws_autoscaling_group" "asg" {
  name = "asg"
  launch_template {
    id      = aws_launch_template.lt.id
    version = "$Latest"
  }
  desired_capacity = 2
  min_size         = 1
  max_size         = 5

  vpc_zone_identifier = data.aws_subnets.default.ids
  target_group_arns   = [aws_lb_target_group.tg.arn]
  health_check_type   = "ELB"


}