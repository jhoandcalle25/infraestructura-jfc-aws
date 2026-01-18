variable "region_aws" {
  type        = string
  description = "Region de los recursos"
}

variable "vpc_cidr" {
  type        = string
  description = "Bloque CIDR de la VPC"
}

variable "subnet_publicas_cidr" {
  type        = list(string)
  description = "Bloque CIDR de las subredes publicas"
}

variable "subnet_privadas_cidr" {
  type        = list(string)
  description = "bloque CIDR de las subredes privadas"
}

variable "subnet_db_privadas_cidr" {
  type        = list(string)
  description = "Bloque CIDR de las subredes privadas para las DB"
}

variable "azs" {
  type        = list(string)
  description = "Zonas de disponibilidad"
}

variable "project_name" {
  type        = string
  description = "Nombre del Proyecto"
}

variable "environment" {
  type        = string
  description = "Entorno"
}

variable "owner" {
  type        = string
  description = "Responsable"
}

variable "container_port" {
  type        = number
  description = "Puerto de los contenedores"
}

variable "health_check_path" {
  type        = string
  description = "Health check del path de balanceador de cargas"
}

variable "ecs_min_capacity" {
  type        = number
  description = "Numero minimo de tareas"
}

variable "ecs_max_capacity" {
  type        = number
  description = "Numero maximo de tareas"
}

variable "ecs_cpu_target" {
  type        = number
  description = "Porcentaje de CPU para activar el autoscaling"
}

variable "db_name" {
  type        = string
  description = "Nombre de la base de datos"
}

variable "db_master_username" {
  type        = string
  sensitive   = true
  description = "usuario master de la base de datos para la data"
}

variable "db_master_password" {
  type        = string
  sensitive   = true
  description = "contrasena de la master"
}

variable "aurora_instance_class" {
  type        = string
  description = "familia de instancia de la base de datos"
}

variable "aurora_replica_count" {
  type        = number
  description = "Numero de replicas de la base de datos"
}

variable "aurora_backup_retention_period" {
  type        = number
  description = "Dias de retencion de los backups"
}

variable "ecs_task_cpu" {
  type        = number
  description = "CPU para las tareas de ecs"
}

variable "ecs_task_memory" {
  type        = number
  description = "Memoria para las tareas de ecs"
}

variable "container_image" {
  type        = string
  description = "Imagen del contenedor"
}

variable "enable_cloudfront" {
  type        = bool
  description = "habilitar la creacion de Cloudfront"
}

variable "enable_waf" {
  type        = bool
  description = "Habilitar WAF para Cloudfront"
}

variable "cloudfront_price_class" {
  type        = string
  description = "Clase de precio para cloudfront"
}

variable "cloudfront_default_ttl" {
  type        = number
  description = "TTL por defecto para cloudfront para la cache"
}

variable "cloudfront_max_ttl" {
  type        = number
  description = "TTL maximo para cloudfront para cache"
}

variable "acm_certificate_arn" {
  type        = string
  description = "ARN del certificado para usar HTTPS (se requiere si se utiliza cloudfront)"
}

variable "aurora_engine_version" {
  type        = string
  description = "Version del motor de la base de datos"
}