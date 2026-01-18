terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Backend para estado remoto en producción
  backend "s3" {
    bucket         = "infra-jfc-terraform-state-prod"
    key            = "prod/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "infra-jfc-terraform-locks"
  }
}

provider "aws" {
  region = var.region_aws
}

module "infrastructure" {
  source = "../../modules/infrastructure"

  # Variables básicas
  region_aws   = var.region_aws
  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner

  # Networking
  vpc_cidr                 = var.vpc_cidr
  subnet_publicas_cidr     = var.subnet_publicas_cidr
  subnet_privadas_cidr     = var.subnet_privadas_cidr
  subnet_db_privadas_cidr  = var.subnet_db_privadas_cidr
  azs                      = var.azs

  # ECS Configuration
  container_port      = var.container_port
  health_check_path   = var.health_check_path
  ecs_min_capacity    = var.ecs_min_capacity
  ecs_max_capacity    = var.ecs_max_capacity
  ecs_cpu_target      = var.ecs_cpu_target
  ecs_task_cpu        = var.ecs_task_cpu
  ecs_task_memory     = var.ecs_task_memory
  container_image     = var.container_image

  # Database Configuration
  db_name                        = var.db_name
  db_master_username             = var.db_master_username
  db_master_password             = var.db_master_password
  aurora_instance_class          = var.aurora_instance_class
  aurora_replica_count           = var.aurora_replica_count
  aurora_backup_retention_period = var.aurora_backup_retention_period
  aurora_engine_version          = var.aurora_engine_version

  # CloudFront and WAF
  enable_cloudfront        = var.enable_cloudfront
  enable_waf              = var.enable_waf
  cloudfront_price_class  = var.cloudfront_price_class
  cloudfront_default_ttl  = var.cloudfront_default_ttl
  cloudfront_max_ttl      = var.cloudfront_max_ttl
  acm_certificate_arn     = var.acm_certificate_arn
}