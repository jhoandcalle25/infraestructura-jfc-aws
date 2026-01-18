# infra-jfc-aws

Infraestructura AWS modularizada con Terraform para múltiples ambientes (dev, qa, producción).

## Estructura del Proyecto

```
infra-jfc-aws/
├── modules/
│   └── infrastructure/          # Módulo principal con todos los recursos
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── vpc.tf
│       ├── alb.tf
│       ├── ecs.tf
│       ├── aurora.tf
│       ├── security_groups.tf
│       ├── autoscaling.tf
│       ├── cloudfront.tf
│       ├── cloudwatch.tf
│       ├── secretmanager.tf
│       ├── vpcendpoints.tf
│       └── waf.tf
├── environments/
│   ├── dev/                     # Ambiente de desarrollo
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── terraform.tfvars
│   │   └── deploy.bat
│   ├── qa/                      # Ambiente de QA
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── terraform.tfvars
│   │   └── deploy.bat
│   └── prod/                    # Ambiente de producción
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── terraform.tfvars
│       └── deploy.bat
└── README.md
```

## Componentes de Infraestructura

- **VPC**: Red privada virtual con subredes públicas y privadas
- **ALB**: Application Load Balancer para distribución de tráfico
- **ECS**: Cluster de contenedores con auto-scaling
- **Aurora**: Base de datos MySQL con réplicas de lectura
- **CloudFront**: CDN global (opcional)
- **WAF**: Web Application Firewall (opcional)
- **CloudWatch**: Monitoreo y logs
- **Secrets Manager**: Gestión segura de credenciales

## Configuración por Ambiente

### Desarrollo (dev)
- Recursos mínimos para reducir costos
- Sin réplicas de base de datos
- CloudFront deshabilitado
- Instancias pequeñas (t3.small)

### QA (qa)
- Recursos medios para pruebas
- Una réplica de base de datos
- CloudFront habilitado
- Instancias medias (t3.medium)

### Producción (prod)
- Recursos completos para alta disponibilidad
- Múltiples réplicas de base de datos
- CloudFront y WAF habilitados
- Instancias grandes (r5.large)
- Estado remoto en S3 con DynamoDB

## Uso

### Prerrequisitos

1. **Terraform** instalado (>= 1.0)
2. **AWS CLI** configurado con credenciales
3. Permisos de AWS para crear recursos

### Despliegue Rápido

Para cada ambiente, navega al directorio correspondiente y ejecuta el script:

```bash
# Desarrollo
cd environments/dev
deploy.bat

# QA
cd environments/qa
deploy.bat

# Producción
cd environments/prod
deploy.bat
```

### Despliegue Manual

```bash
# Navegar al ambiente deseado
cd environments/dev  # o qa, prod

# Inicializar Terraform
terraform init

# Validar configuración
terraform validate

# Ver plan de cambios
terraform plan -var-file="terraform.tfvars"

# Aplicar cambios
terraform apply -var-file="terraform.tfvars"
```

### Destruir Infraestructura

```bash
cd environments/[ambiente]
terraform destroy -var-file="terraform.tfvars"
```

## Configuración de Variables

Cada ambiente tiene su archivo `terraform.tfvars` con valores específicos:

### Variables Importantes

- `project_name`: Nombre del proyecto
- `environment`: Ambiente (dev, qa, prod)
- `vpc_cidr`: Rango de IPs de la VPC
- `aurora_instance_class`: Tipo de instancia de base de datos
- `ecs_min_capacity` / `ecs_max_capacity`: Capacidad de auto-scaling
- `enable_cloudfront`: Habilitar CloudFront
- `enable_waf`: Habilitar WAF

### Seguridad

⚠️ **IMPORTANTE**: Cambiar las credenciales por defecto:

```hcl
db_master_username = "admin"
db_master_password = "TU_PASSWORD_SEGURO"  # Cambiar esto
```

## Estado Remoto (Producción)

Para producción, se recomienda configurar estado remoto:

1. Crear bucket S3: `infra-jfc-terraform-state-prod`
2. Crear tabla DynamoDB: `infra-jfc-terraform-locks`
3. El backend ya está configurado en `environments/prod/main.tf`

## Outputs Importantes

Después del despliegue, obtendrás:

- `service_url`: URL de la aplicación
- `alb_dns_name`: DNS del load balancer
- `vpc_id`: ID de la VPC creada
- `ecs_cluster_name`: Nombre del cluster ECS
- `aurora_endpoint`: Endpoint de la base de datos

## Monitoreo

- CloudWatch Logs para contenedores ECS
- Métricas de auto-scaling
- Alarmas de CPU y memoria
- Health checks del ALB

## Costos Estimados

- **Dev**: ~$50-100/mes
- **QA**: ~$150-250/mes  
- **Prod**: ~$300-500/mes

*Los costos pueden variar según el uso y la región*

## Soporte

Para dudas o problemas, contactar al equipo de infraestructura.