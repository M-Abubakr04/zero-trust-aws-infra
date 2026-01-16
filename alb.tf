resource "aws_lb" "internal_alb" {
  name               = "zt-internal-alb"
  internal           = true
  load_balancer_type = "application"

  subnets = [
    aws_subnet.private_subnet_a.id,
    aws_subnet.private_subnet_b.id
  ]

  security_groups = [aws_security_group.alb_sg.id]
}

resource "aws_lb_target_group" "tg" {
  name     = "zt-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id  = aws_vpc.zt_vpc.id
}

resource "aws_lb_listener" "listener" {
  load_balancer_arn = aws_lb.internal_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
}

