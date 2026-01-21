resource "aws_autoscaling_group" "web" {
  min_size = 2
  desired_capacity = 2
  max_size = 4
  vpc_zone_identifier = [aws_subnet.private.id]

  launch_template {
    id = aws_launch_template.web.id
    version = "$Latest"
  }
}
