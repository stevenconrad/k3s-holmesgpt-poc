\# Monitoring — Stack Prometheus / Grafana / Alertmanager



Ce dossier documente le déploiement de la stack d'observabilité sur le cluster K3s, via le chart Helm `kube-prometheus-stack`. Il couvre l'installation, les limites de ressources adaptées à un hôte de 8 Go, l'accès à Grafana, et le comportement des alertes.



\## Prérequis



| Élément | Détail |

|---|---|

| Helm | Version 3.x |

| Cluster | K3s opérationnel (serveur + worker) |

| Namespace | `monitoring` (créé à l'installation) |

| Accès | `kubectl` configuré vers le cluster |



\## Installation



```bash

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts

helm repo update



helm install monitoring prometheus-community/kube-prometheus-stack \\

&#x20; --namespace monitoring \\

&#x20; --create-namespace \\

&#x20; -f values.yaml



\## Accès à Grafana



```

kubectl port-forward -n monitoring svc/monitoring-grafana 3000:80 --address 0.0.0.0

```

http://localhost:3000



\## Accès à Prometheus


```

kubectl port-forward -n monitoring svc/monitoring-grafana 9090:9090 --address 0.0.0.0

```

http://localhost:9090



\## Accès à Alertmanager



```

kubectl port-forward -n monitoring svc/monitoring-grafana 9093:9093 --address 0.0.0.0

```

http://localhost:9093



\### Alertes



Aucune règle d'alerte personnalisée n'a été écrite. Les alertes qui se déclenchent sont celles intégrées par défaut au chart kube-prometheus-stack .



Le chart active par défaut un ensemble de PrometheusRule couvrant l'état du cluster, des nœuds, des Pods, du plan de contrôle.



