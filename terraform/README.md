# Terraform — Provisionnement du cluster K3s

Ce dossier Terraform provisionne les deux machines virtuelles qui hébergent le cluster K3s, ainsi que le réseau NAT et le pool de stockage libvirt associés.

## Prérequis

| Élément | Détail |
|---|---|
| Hyperviseur | KVM/QEMU + libvirt |
| Provider Terraform | `dmacvicar/libvirt` version `0.8.3` |
| Image cloud | Ubuntu 24.04 LTS (`noble-server-cloudimg-amd64.img`) |
| Réseau libvirt | Aucun réseau `default` requis ; le réseau `k3s-net` est créé par Terraform |
| Clé SSH | Une clé publique à injecter dans les VM via cloud-init |

Installation des dépendances sur Kali/Debian :

```bash
sudo apt install qemu-kvm libvirt-daemon-system libvirt-clients bridge-utils cloud-image-utils
```

Téléchargement de l'image cloud
```bash
wget https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img
```

Fournir la clé SSH publique
Soit utiliser
```
terraform apply -var=
```
Soit renseigner la clé dans un fichier terraform.tfvars avec le contenu
```
ssh_public_key = "ssh-ed25519 AAAA... votre_clé"
```
## Fin de configuration 
<img src="../docs/captures/terraform.png" width="700" alt="Ressources créées">
<img src="../docs/captures/cluster.png" width="700" alt="Cluster">
