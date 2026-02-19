resource "aws_lb" "app_lb" {
  count              = var.enable_alb ? 1 : 0
  name               = "${var.project_name}-alb"
  load_balancer_type = "application"
  
  subnets = [
  aws_subnet.public_subnet_1.id,
  aws_subnet.public_subnet_2.id
]

  security_groups    = [aws_security_group.app_sg.id]
}

data "aws_subnets" "default" {}
