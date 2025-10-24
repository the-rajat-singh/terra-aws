resource "aws_lb" "lb" {
  name               = var.lb_name
  load_balancer_type = "application"
  security_groups    = [var.sg_id]
  subnets = [
    var.pub_sn,
    var.pub_sn2
  ]
}

resource "aws_lb_target_group" "tg" {
  name                 = var.tg_name
  port                 = 80
  protocol             = "HTTP"
  vpc_id               = var.newvpc
  deregistration_delay = 30
}

resource "aws_lb_listener" "targetec2" {
  load_balancer_arn = aws_lb.lb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
}


