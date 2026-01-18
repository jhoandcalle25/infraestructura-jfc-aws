#balanceador de cargas
resource "aws_lb" "main" {
  name               = "${var.project_name}-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb_sg.id]
  subnets            = aws_subnet.public[*].id

  enable_deletion_protection = var.environment == "Produccion" ? true : false

  tags = {
    Name  = "${var.project_name}-alb"
    Env   = var.environment
    Owner = var.owner
  }
}

#Grupo de destino
resource "aws_lb_target_group" "main" {
  name        = "${var.project_name}-tg"
  port        = var.container_port
  protocol    = "HTTP"
  vpc_id      = aws_vpc.main.id
  target_type = "ip"

  health_check {
    healthy_threshold   = 2
    unhealthy_threshold = 2
    timeout             = 5
    interval            = 30
    path                = var.health_check_path
    matcher             = "200-299"
  }

  tags = {
    Name  = "${var.project_name}-tg"
    Env   = var.environment
    Owner = var.owner
  }
}

# Agente de escucha por el puerto  80
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.main.arn
  }

  tags = {
    Name  = "${var.project_name}-http-listener"
    Env   = var.environment
    Owner = var.owner
  }
}

# Agente de escucha por el puerto 443 si se habilita cloudfront y se crea un certificado
resource "aws_lb_listener" "https" {
  count             = var.enable_cloudfront && var.acm_certificate_arn != "" ? 1 : 0
  load_balancer_arn = aws_lb.main.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = var.acm_certificate_arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.main.arn
  }

  tags = {
    Name  = "${var.project_name}-https-listener"
    Env   = var.environment
    Owner = var.owner
  }
}