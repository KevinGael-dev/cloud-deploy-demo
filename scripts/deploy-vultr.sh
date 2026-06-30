#!/bin/bash
# Ejecutar desde tu maquina LOCAL (con kubectl configurado para
# apuntar al cluster k3s en Vultr, ver README.md / Word de pasos).

set -e

cd "$(dirname "$0")/../vultr-k3s"

echo ">> Aplicando Deployment..."
kubectl apply -f deployment.yaml

echo ">> Aplicando Service NodePort..."
kubectl apply -f service-nodeport.yaml

echo ">> Aplicando Service ClusterIP (para el Ingress)..."
kubectl apply -f service-clusterip.yaml

echo ">> Aplicando Ingress..."
kubectl apply -f ingress.yaml

echo ""
echo ">> Estado actual:"
kubectl get deployments
kubectl get pods -o wide
kubectl get svc
kubectl get ingress
