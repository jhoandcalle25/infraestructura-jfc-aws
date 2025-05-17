# VPC 
output "vpc_id" {
  description = "ID de la VPC creada"
  value       = aws_vpc.main.id
}
#Subredes publicas
output "public_subnets" {
  description = "IDs de las subredes públicas"
  value       = aws_subnet.public[*].id
}
#subredes privadas
output "private_subnets" {
  description = "IDs de las subredes privadas"
  value       = aws_subnet.private[*].id
}

# Nombre de cluster ecs
output "ecs_cluster_name" {
  description = "Nombre del cluster ECS"
  value       = aws_ecs_cluster.main.name
}
# Nombre del servicio ecs
output "ecs_service_name" {
  description = "Nombre del servicio ECS"
  value       = aws_ecs_service.main.name
}
# ARN de la definicion de tarea
output "ecs_task_definition_arn" {
  description = "ARN de la definición de tareas ECS"
  value       = aws_ecs_task_definition.main.arn
}

# DNS del balanceador de cargas de aplicaciones
output "alb_dns_name" {
  description = "DNS name del Application Load Balancer"
  value       = aws_lb.main.dns_name
}

#Id de la zona del balanceador 
output "alb_zone_id" {
  description = "Zone ID del ALB"
  value       = aws_lb.main.zone_id
}

# ARN de grupo de distino
output "target_group_arn" {
  description = "ARN del target group"
  value       = aws_lb_target_group.main.arn
}

#URL del servicio 
output "service_url" {
  description = "URL del servicio a través del ALB"
  value       = "http://${aws_lb.main.dns_name}"
}

# Identificador del cluster de Aurora
output "aurora_cluster_identifier" {
  description = "Identificador del cluster Aurora"
  value       = aws_rds_cluster.aurora.cluster_identifier
}

#Endpoint de la base de datos de escritura 
output "aurora_endpoint" {
  description = "Endpoint del writer del cluster Aurora"
  value       = aws_rds_cluster.aurora.endpoint
  sensitive   = true
}

#Endpoint de la base de datos de lectura
output "aurora_reader_endpoint" {
  description = "Endpoint del reader del cluster Aurora"
  value       = aws_rds_cluster.aurora.reader_endpoint
  sensitive   = true
}

output "aurora_master_username" {
  description = "Nombre de usuario maestro del cluster Aurora"
  value       = aws_rds_cluster.aurora.master_username
  sensitive   = true
}

output "aurora_cluster_arn" {
  description = "ARN del cluster Aurora"
  value       = aws_rds_cluster.aurora.arn
}

output "aurora_database_name" {
  description = "Nombre de la base de datos inicial"
  value       = aws_rds_cluster.aurora.database_name
}

output "aurora_instance_endpoints" {
  description = "Endpoints de las instancias Aurora"
  value       = aws_rds_cluster_instance.aurora_primary[*].endpoint
  sensitive   = true
}

output "aurora_subnet_group_name" {
  description = "Nombre del grupo de subredes para Aurora"
  value       = aws_db_subnet_group.aurora.name
}

# Grupos de seguridad
output "alb_security_group_id" {
  description = "ID del security group del ALB"
  value       = aws_security_group.alb_sg.id
}

output "ecs_security_group_id" {
  description = "ID del security group de ECS"
  value       = aws_security_group.ecs_sg.id
}

output "aurora_security_group_id" {
  description = "ID del security group de Aurora"
  value       = aws_security_group.aurora_sg.id
}

# Autoescalado del ecs
output "ecs_autoscaling_policy_arn" {
  description = "ARN de la política de auto scaling para ECS"
  value       = aws_appautoscaling_policy.ecs_cpu_scaling.arn
}

# Politica IAM del ecs
output "ecs_task_execution_role_arn" {
  description = "ARN del rol de ejecución de tareas ECS"
  value       = aws_iam_role.ecs_task_execution_role.arn
}