resource "aws_sns_topic" "alarms" {
  name = "${var.project_name}-alarms-topic"
  tags = {
    Name  = "${var.project_name}-alarms-topic"
    Env   = var.environment
    Owner = var.owner
  }
}

# Alarmas para ECS
resource "aws_cloudwatch_metric_alarm" "ecs_high_cpu" {
  alarm_name          = "${var.project_name}-ecs-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/ECS"
  period              = 300  
  threshold           = 80   
  statistic           = "Average"
  alarm_description   = "Alarma cuando el uso promedio de CPU supera el 80%"
  treat_missing_data  = "ignore"
  
  dimensions = {
    ClusterName = aws_ecs_cluster.main.name
    ServiceName = aws_ecs_service.main.name
  }

  alarm_actions = [aws_sns_topic.alarms.arn]
}

resource "aws_cloudwatch_metric_alarm" "ecs_high_memory" {
  alarm_name          = "${var.project_name}-ecs-high-memory"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "MemoryUtilization"
  namespace           = "AWS/ECS"
  period              = 300
  threshold           = 80
  statistic           = "Average"
  alarm_description   = "Alarma cuando el uso de memoria supera el 80%"

  dimensions = {
    ClusterName = aws_ecs_cluster.main.name
    ServiceName = aws_ecs_service.main.name
  }

  alarm_actions = [aws_sns_topic.alarms.arn]
}

# Alarmas para Aurora
resource "aws_cloudwatch_metric_alarm" "aurora_high_cpu" {
  alarm_name          = "${var.project_name}-aurora-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/RDS"
  period              = 300
  threshold           = 80
  statistic           = "Average"
  alarm_description   = "Alarma cuando el uso de CPU de Aurora supera el 80%"

  dimensions = {
    DBClusterIdentifier = aws_rds_cluster.aurora.cluster_identifier
  }

  alarm_actions = [aws_sns_topic.alarms.arn]
}

resource "aws_cloudwatch_metric_alarm" "aurora_low_free_storage" {
  alarm_name          = "${var.project_name}-aurora-low-storage"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = 2
  metric_name         = "FreeLocalStorage"
  namespace           = "AWS/RDS"
  period              = 3600  
  threshold           = 10737418240  
  statistic           = "Minimum"
  alarm_description   = "Alarma cuando el almacenamiento libre es menor a 10GB"

  dimensions = {
    DBClusterIdentifier = aws_rds_cluster.aurora.cluster_identifier
  }

  alarm_actions = [aws_sns_topic.alarms.arn]
}

# Alarma para ALB
resource "aws_cloudwatch_metric_alarm" "alb_high_5xx" {
  alarm_name          = "${var.project_name}-alb-high-5xx"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "HTTPCode_Target_5XX_Count"
  namespace           = "AWS/ApplicationELB"
  period              = 300
  threshold           = 10  
  statistic           = "Sum"
  alarm_description   = "Alarma por incremento en errores 5XX en el ALB"

  dimensions = {
    LoadBalancer = aws_lb.main.arn_suffix
  }

  alarm_actions = [aws_sns_topic.alarms.arn]
}