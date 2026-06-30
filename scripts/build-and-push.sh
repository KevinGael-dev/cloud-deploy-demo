#!/bin/bash
# Ejecutar desde tu maquina LOCAL, dentro de la carpeta del proyecto.
# Construye la imagen Docker de la app y la sube a GitHub Container
# Registry (ghcr.io) usando el CLI de GitHub (gh) ya autenticado.
#
# Uso: ./build-and-push.sh tu-usuario-github

set -e

if [ -z "$1" ]; then
  echo "Uso: $0 <tu-usuario-github>"
  exit 1
fi

GH_USER="$1"
IMAGE="ghcr.io/${GH_USER}/cloud-deploy-demo:latest"

echo ">> Autenticando Docker en ghcr.io usando el token de gh CLI..."
gh auth token | docker login ghcr.io -u "${GH_USER}" --password-stdin

echo ">> Construyendo imagen ${IMAGE}..."
docker build -t "${IMAGE}" ../app

echo ">> Subiendo imagen a ghcr.io..."
docker push "${IMAGE}"

echo ""
echo "Imagen publicada: ${IMAGE}"
echo "Recuerda actualizar 'image:' en vultr-k3s/deployment.yaml con este valor"
echo "y, si el repositorio/paquete es privado, crear un imagePullSecret en k3s."
