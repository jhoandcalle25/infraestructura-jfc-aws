@echo off
echo Desplegando infraestructura en ambiente de DESARROLLO...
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
set /p CONFIRM="¿Deseas aplicar los cambios? (y/N): "
if /i "%CONFIRM%"=="y" (
    echo Aplicando cambios...
    terraform apply -var-file="terraform.tfvars" -auto-approve
    echo.
    echo ¡Despliegue completado!
    echo.
    echo Outputs importantes:
    terraform output
) else (
    echo Despliegue cancelado.
)

pause