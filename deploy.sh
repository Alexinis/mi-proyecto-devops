#!/bin/bash

BUCKET="boe-devops-alexis"

echo "Iniciando despliegue..."

aws s3 sync . s3://$BUCKET --exclude ".git/*"

if [ $? -eq 0 ]; then
    echo "Despliegue exitoso 🚀"
else
    echo "Error en despliegue ❌"
fi
