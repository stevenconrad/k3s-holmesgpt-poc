\# HolmesGPT — Agent IA de diagnostic Kubernetes



Ce dossier documente l'installation, la configuration et l'utilisation de HolmesGPT comme agent de diagnostic pour le cluster K3s. Il couvre la connexion à OpenRouter, les commandes d'investigation, les résultats obtenus sur les pannes simulées, et les choix techniques.



\## Prérequis



| Élément | Détail |

|---|---|

| Python | 3.11 à 3.13 (Python 3.14 non supporté actuellement) |

| pipx | Pour l'installation isolée |

| Clé API OpenRouter | `sk-or-...` |

| Kubeconfig | Accès au cluster K3s |

| Modèle | Modèle supportant le tool calling |



\## Installation



```bash

pipx install holmesgpt

