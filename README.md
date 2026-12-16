# POC : Agent IA de diagnostic Kubernetes (K3s + HolmesGPT)

## Objectif
Démontrer la faisabilité d'un agent IA capable de diagnostiquer automatiquement des pannes dans un cluster Kubernetes, en utilisant HolmesGPT et un LLM via OpenRouter.

## Architecture
- Cluster K3s (2 VM) provisionné avec Terraform (libvirt) et configuré avec Ansible
- Observabilité : Prometheus / Alertmanager / Grafana (Helm)
- Agent : HolmesGPT, connecté à OpenRouter
- 4 pannes simulées : ImagePullBackOff, CrashLoopBackOff, OOMKilled, Pending

## Résultats
- 4 pannes diagnostiquées avec cause racine identifiée
- Coût : le modèle choisi pour ce poc est gratuit
- Sécurité : accès en lecture seule au cluster

## Structure du dépôt
[`providers.tf`](terraform/providers.tf)
```
k3s-holmes-poc/
├── README.md
├── .gitignore
│
├── terraform/
│   ├── providers.tf [`providers.tf`](terraform/providers.tf)
│   ├── variables.tf
│   ├── main.tf
│   ├── outputs.tf
│   ├── cloud-init.yaml
│   ├── templates/
│   │   └── inventory.tftpl
│   └── README.md
│
├── ansible/
│   ├── ansible.cfg
│   ├── inventory.ini          # généré par Terraform
│   ├── site.yml
│   └── roles/
│       ├── k3s_server/
│       │   └── tasks/main.yml
│       └── k3s_agent/
│           └── tasks/main.yml
│
├── monitoring/
│   ├── values.yaml            # limites de ressources pour kube-prometheus-stack
│   └── alert-rules.yaml       # PrometheusRule pour ImagePullBackOff / CrashLoopBackOff
│
├── holmes/
│   ├── README.md
│   ├── commands.md            # les commandes holmes ask / investigate utilisées
│   └── reports/               # rapports d'investigation générés
│       └── broken-image.txt
│
├── manifests/
│   └── broken-apps.yaml       # les 4 pods défectueux
│
└── docs/
    ├── architecture.md
    ├── reseau-port-forwarding.md
```

## Reproductibilité
1. `cd terraform && terraform apply`
2. `cd ansible && ansible-playbook -i inventory.ini site.yml`
3. `helm install monitoring ...`
4. `kubectl apply -f manifests/broken-apps.yaml`
5. `holmes ask "..." --model="openrouter/..."`

## Limites connues
- Déclenchement automatique sur alerte Alertmanager non natif dans HolmesGPT
- Modèles gratuits instables pour le tool calling
