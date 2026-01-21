resource "aws_lb" "web" {
  load_balancer_type = "application"
  subnets = [aws_subnet.public.id]
  security_groups = [aws_security_group.alb_sg.id]
}

resource "aws_lb_target_group" "web" {
  port = 80
  protocol = "HTTP"
  vpc_id = aws_vpc.main.id
}
