variable "ssh_public_key" {
  description = "Clé SSH publique à injecter dans les VM"
  type        = string
  default     = ""
}

variable "server_memory_mb" {
  description = "Mémoire de la VM serveur K3s en Mo"
  type        = number
  default     = 3072
}

variable "worker_memory_mb" {
  description = "Mémoire de la VM worker K3s en Mo"
  type        = number
  default     = 2560
}

variable "disk_size_gb" {
  description = "Taille du disque de chaque VM en Go"
  type        = number
  default     = 20
}
