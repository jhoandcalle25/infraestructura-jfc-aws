@echo off
echo Desplegando infraestructura en ambiente de PRODUCCION...
echo.
echo ATENCION: Este es el ambiente de PRODUCCION
echo.

cd /d "%~dp0"

echo Inicializando Terraform...
terraform init

echo.
echo Validando configuracion...
terraform validate

echo.
echo Planificando cambios...
terraform plan -var-file="terraform.tfvars"

echo.
echo IMPORTANTE: Revisa cuidadosamente el plan antes de continuar
set /p CONFIRM="¿Deseas aplicar los cambios en PRODUCCION? (y/N): "
if /i "%CONFIRM%"=="y" (
    set /p DOUBLE_CONFIRM="¿Estas SEGURO de aplicar en PRODUCCION? (y/N): "
    if /i "%DOUBLE_CONFIRM%"=="y" (
        echo Aplicando cambios en PRODUCCION...
        terraform apply -var-file="terraform.tfvars"
        echo.
        echo ¡Despliegue completado!
        echo.
        echo Outputs importantes:
        terraform output
    ) else (
        echo Despliegue cancelado.
    )
) else (
    echo Despliegue cancelado.
)

pause