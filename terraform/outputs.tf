output "server_ip" {
  description = "Adresse IP de la VM serveur K3s"
  value       = libvirt_domain.node["k3s-server"].network_interface[0].addresses[0]
}

output "worker_ip" {
  description = "Adresse IP de la VM worker K3s"
  value       = libvirt_domain.node["k3s-worker"].network_interface[0].addresses[0]
}
