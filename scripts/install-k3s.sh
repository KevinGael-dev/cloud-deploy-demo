#!/bin/bash
# Ejecutar este script DENTRO del servidor Vultr (por SSH), como root.
# Instala k3s en modo servidor unico (single-node) con un solo comando.

set -e

echo ">> Instalando k3s..."
curl -sfL https://get.k3s.io | sh -

echo ">> Esperando a que el nodo este listo..."
sleep 10

echo ">> Verificando instalacion:"
sudo k3s kubectl get nodes

echo ""
echo "k3s instalado correctamente."
echo "Para usar kubectl desde tu maquina local, copia el archivo:"
echo "  /etc/rancher/k3s/k3s.yaml"
echo "y cambia 'server: https://127.0.0.1:6443' por la IP publica del servidor."
