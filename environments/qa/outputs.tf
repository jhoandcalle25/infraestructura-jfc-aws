# Outputs del ambiente de desarrollo

output "vpc_id" {
  description = "ID de la VPC creada"
  value       = module.infrastructure.vpc_id
}

output "alb_dns_name" {
  description = "DNS name del Application Load Balancer"
  value       = module.infrastructure.alb_dns_name
}

output "service_url" {
  description = "URL del servicio a través del ALB"
  value       = module.infrastructure.service_url
}

output "ecs_cluster_name" {
  description = "Nombre del cluster ECS"
  value       = module.infrastructure.ecs_cluster_name
}

output "aurora_endpoint" {
  description = "Endpoint del writer del cluster Aurora"
  value       = module.infrastructure.aurora_endpoint
  sensitive   = true
}