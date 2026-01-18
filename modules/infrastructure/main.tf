# Módulo de infraestructura principal
# Este archivo incluye todos los recursos de infraestructura

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Incluir todos los archivos de recursos
# Los archivos .tf se incluyen automáticamente en el mismo directorio