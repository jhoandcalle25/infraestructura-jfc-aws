variable "region_aws" {
  type        = string
  default     = "us-east-1"
  description = "Region de los recurso"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "Bloque CIDR de la VPC"
}

variable "subnet_publicas_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  description = "Bloque CIDR de las subredes publicas"
}

variable "subnet_privadas_cidr" {
  type        = list(string)
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
  description = "bloque CIDR de las subredes privadas"
}

variable "subnet_db_privadas_cidr" {
  type        = list(string)
  default     = ["10.0.5.0/24", "10.0.6.0/24"]
  description = "Bloque CIDR de las subredes privadas para las DB"
}

variable "azs" {
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
  description = "Zonas de disponiblidad"
}

variable "project_name" {
  type        = string
  default     = "Infra-jfc"
  description = "Nombre del Projecto"
}

variable "environment" {
  type        = string
  default     = "Desarrollo"
  description = "Entorno"
}

variable "owner" {
  type        = string
  default     = "Jhoan"
  description = "Responsable"
}

variable "container_port" {
  type        = number
  default     = 80
  description = "Puero de los contenedores"
}

variable "health_check_path" {
  type        = string
  default     = "/"
  description = "Health check del path de balanceador de cargas"
}

variable "ecs_min_capacity" {
  type        = number
  default     = 1
  description = "Numero minimo de tareas"
}

variable "ecs_max_capacity" {
  type        = number
  default     = 4
  description = "Numero maximo de tareas"
}

variable "ecs_cpu_target" {
  type        = number
  default     = 70
  description = "Procentaje de CPU para activar el autoscaling"
}

variable "db_name" {
  type        = string
  default     = "appdb"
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
  default     = "db.t3.medium"
  description = "familia de instancia de la base de datos"
}

variable "aurora_replica_count" {
  type        = number
  default     = 1
  description = "Numero de replicas de la base de datos"
}

variable "aurora_backup_retention_period" {
  type        = number
  default     = 7
  description = "Dias de retencion de los backups"
}

variable "ecs_task_cpu" {
  type        = number
  default     = 256
  description = "CPU para las tareas de ecs"
}

variable "ecs_task_memory" {
  type        = number
  default     = 512
  description = "Memoria para las tareas de ecs"
}

variable "container_image" {
  type        = string
  default     = "nginx:latest"
  description = "Imagen del contendor"
}

### Activa CloudFront 
#enable_cloudfront = true
variable "enable_cloudfront" {
  type        = bool
  default     = false
  description = "habilitar la creacionde de Cloudfront"
}

##Activa WAF 
##enable_waf = true
variable "enable_waf" {
  type        = bool
  default     = false
  description = "Hablilitar WAF para Cloudfront "
}
### Configuración adicional recomendada:
### cloudfront_price_class = "PriceClass_200"  # O "PriceClass_All" para cobertura global
###cloudfront_default_ttl = 3600              # 1 hora de cache por defecto
###cloudfront_max_ttl = 86400                 # 1 día máximo de cache
variable "cloudfront_price_class" {
  type        = string
  default     = "PriceClass_100"
  description = "Clase de precio para cloudfront"
}

variable "cloudfront_default_ttl" {
  type        = number
  default     = 3600
  description = "TTL por defecto para cloudfront para la cache"
}

variable "cloudfront_max_ttl" {
  type        = number
  default     = 86400
  description = "TTL maximo para cloudfront para cache"
}

#### Necesario si se usa HTTPS 
#### acm_certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/xxxxxx-xxxx-xxxx-xxxx-xxxxxxxx"
variable "acm_certificate_arn" {
  type        = string
  default     = ""
  description = "ARN del certificado para usar HTTPS (se requiere si se utiliza cloudfront)"
}

variable "aurora_engine_version" {
  type        = string
  default     = "5.7.mysql_aurora.2.07.1"  
  description = "Version del motor de la base de datos"
}