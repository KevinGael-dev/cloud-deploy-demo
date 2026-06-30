# Demo: PaaS vs Self-Managed Kubernetes ("no todo es hiperescalar")

Este proyecto demuestra dos formas distintas de desplegar la misma
aplicacion web (Node.js/Express):

1. **DigitalOcean App Platform** (PaaS): despliegue automatizado con un
   manifest `app.yaml`, sin tocar servidores ni contenedores manualmente.
2. **Vultr + k3s** (Kubernetes self-managed): se crea un VPS desde cero,
   se instala k3s con un solo comando, y se despliega la app usando
   `kubectl` y manifiestos `deployment.yaml`, simulando un entorno de
   nube privada / on-premise.

Consulta el documento Word **"Guia_de_pasos.docx"** para la guia
completa, paso a paso, de como poner en marcha ambos entornos.

## Estructura del proyecto

```
proyecto/
├── app/                        # Aplicacion Node.js/Express
│   ├── server.js
│   ├── package.json
│   └── Dockerfile
├── digitalocean/
│   └── app.yaml                # Manifest de DigitalOcean App Platform
├── vultr-k3s/
│   ├── deployment.yaml         # Deployment de Kubernetes
│   ├── service-nodeport.yaml   # Service tipo NodePort
│   ├── service-clusterip.yaml  # Service tipo ClusterIP (para el Ingress)
│   └── ingress.yaml            # Ingress basico (Traefik, incluido en k3s)
├── scripts/
│   ├── install-k3s.sh          # Instala k3s en el VPS de Vultr
│   ├── build-and-push.sh       # Construye y sube la imagen Docker a ghcr.io
│   └── deploy-vultr.sh         # Aplica los manifiestos al cluster
└── README.md
```

## Resumen rapido

| | DigitalOcean App Platform | Vultr + k3s |
|---|---|---|
| Tipo | PaaS (gestionado) | Self-managed (IaaS + K8s) |
| Infraestructura | Invisible para el usuario | VPS administrado por ti |
| Despliegue | `doctl apps create --spec app.yaml` | `kubectl apply -f deployment.yaml` |
| Escalado | Automatico / configuracion simple | Manual (replicas, HPA si se configura) |
| Exposicion | Routing interno automatico + dominio | NodePort / Ingress (Traefik) |
| Control | Bajo (abstraido) | Total (SO, red, kubelet, etc.) |

Ver el Word adjunto para el procedimiento detallado.
