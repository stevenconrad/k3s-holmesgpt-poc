# --- Pool de stockage ---
resource "libvirt_pool" "k3s_pool" {
  name = "k3s-pool"
  type = "dir"
  target {
    path = "/var/lib/libvirt/k3s-pool"
  }
}

# --- Réseau NAT ---
resource "libvirt_network" "k3s_net" {
  name      = "k3s-net"
  mode      = "nat"
  domain    = "k3s.local"
  addresses = ["192.168.123.0/24"]

  dhcp {
    enabled = true
  }
  dns {
    enabled    = true
    local_only = false

    forwarders {
      address = "1.1.1.1"
    }
    forwarders {
      address = "8.8.8.8"
    }
  }
}

# --- Image de base ---
resource "libvirt_volume" "ubuntu_base" {
  name   = "ubuntu-24.04-base.qcow2"
  pool   = libvirt_pool.k3s_pool.name
  source = "./noble-server-cloudimg-amd64.img"
  format = "qcow2"
}


# --- Cloud-init par nœud ---
locals {
  nodes = {
    k3s-server = {
      hostname = "k3s-server"
      memory   = var.server_memory_mb
    }
    k3s-worker = {
      hostname = "k3s-worker"
      memory   = var.worker_memory_mb
    }
  }
}

resource "libvirt_volume" "node_disk" {
  for_each = local.nodes

  name           = "${each.key}.qcow2"
  pool           = libvirt_pool.k3s_pool.name
  base_volume_id = libvirt_volume.ubuntu_base.id
  size           = var.disk_size_gb * 1024 * 1024 * 1024
}

resource "libvirt_cloudinit_disk" "init" {
  for_each = local.nodes

  name = "${each.key}-init.iso"
  pool = libvirt_pool.k3s_pool.name
  user_data = templatefile("${path.module}/cloud-init.yaml", {
    hostname       = each.value.hostname
    ssh_public_key = var.ssh_public_key
  })
  meta_data = <<-EOF
    instance-id: ${each.key}
    local-hostname: ${each.value.hostname}
  EOF
}

# --- Domaines ---
resource "libvirt_domain" "node" {
  for_each = local.nodes

  name   = each.key
  memory = each.value.memory
  vcpu   = 2

  cloudinit = libvirt_cloudinit_disk.init[each.key].id

  cpu {
    mode = "host-passthrough"
  }

  network_interface {
    network_id     = libvirt_network.k3s_net.id
    wait_for_lease = true
  }

  disk {
    volume_id = libvirt_volume.node_disk[each.key].id
  }

  console {
    type        = "pty"
    target_port = "0"
    target_type = "serial"
  }
}

# --- Inventaire Ansible ---
resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../ansible/inventory.ini"
  content = templatefile("${path.module}/templates/inventory.tftpl", {
    server_ip = libvirt_domain.node["k3s-server"].network_interface[0].addresses[0]
    worker_ip = libvirt_domain.node["k3s-worker"].network_interface[0].addresses[0]
  })
}
