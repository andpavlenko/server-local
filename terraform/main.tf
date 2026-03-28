# inspiration https://codeberg.org/x33u/terraform-libvirtd-talos/src/branch/main
# inspiration https://github.com/dmacvicar/terraform-provider-libvirt

locals {
  controller_nodes = [
    for i in range(var.controller_count) : {
      name    = "controller_${i}"
      address = cidrhost(var.cluster_network, var.cluster_node_network_first_controller_hostnum + i)
    }
  ]
  worker_nodes = [
    for i in range(var.worker_count) : {
      name    = "worker_${i}"
      address = cidrhost(var.cluster_network, var.cluster_node_network_first_worker_hostnum + i)
    }
  ]
}

# see https://github.com/dmacvicar/terraform-provider-libvirt/blob/v0.8.3/website/docs/r/domain.html.markdown
resource "libvirt_domain" "controller" {
  count      = var.controller_count
  name       = "${var.cluster_name}_${local.controller_nodes[count.index].name}"
  vcpu       = 1
  memory     = 2 * 1024
  machine    = "q35"
  qemu_agent = false
  autostart  = "true"

  cpu {
    mode = "host-passthrough"
  }

  disk {
    volume_id = libvirt_volume.talos_controller[count.index].id
  }

  disk {
    volume_id = libvirt_volume.controller[count.index].id
  }

  boot_device {
    dev = ["hd"]
  }

  # network_interface {
  #   network_id     = libvirt_network.cluster_net.id
  #   addresses      = [local.controller_nodes[count.index].address]
  #   wait_for_lease = true
  # }

  network_interface {
    network_name   = libvirt_network.cluster_net.name
    wait_for_lease = true
  }

  console {
    type        = "pty"
    target_type = "serial"
    target_port = "0"
  }

  graphics {
    type = "vnc"
    # listen_type = "none"
    listen_type = "address"
  }

  # lifecycle {
  #   ignore_changes = [
  #     nvram,
  #     disk[0].wwn,
  #     network_interface[0].addresses,
  #   ]
  # }
}

# see https://github.com/dmacvicar/terraform-provider-libvirt/blob/v0.8.3/website/docs/r/domain.html.markdown
resource "libvirt_domain" "worker" {
  count      = var.worker_count
  name       = "${var.cluster_name}_${local.worker_nodes[count.index].name}"
  vcpu       = 2
  memory     = 4 * 1024
  machine    = "q35"
  qemu_agent = false
  autostart  = "true"

  cpu {
    mode = "host-passthrough"
  }

  disk {
    volume_id = libvirt_volume.talos_worker[count.index].id
  }

  disk {
    volume_id = libvirt_volume.worker[count.index].id
  }

  boot_device {
    dev = ["hd"]
  }

  network_interface {
    network_id     = libvirt_network.cluster_net.id
    addresses      = [local.worker_nodes[count.index].address]
    wait_for_lease = true
  }

  console {
    type        = "pty"
    target_type = "serial"
    target_port = "0"
  }

  graphics {
    type = "vnc"
    # listen_type = "none"
    listen_type = "address"
  }

  # lifecycle {
  #   ignore_changes = [
  #     nvram,
  #     disk[0].wwn,
  #     network_interface[0].addresses,
  #   ]
  # }
}


# resource "libvirt_volume" "vm_disk" {
#   name   = "vm1.qcow2"
#   pool   = "default"
#   format = "qcow2"
#   size   = 20 # в GB
# }

# =======================
# Виртуальная машина
# =======================
# resource "libvirt_domain" "controller" {
#   count  = var.controller_count
#   name   = "${var.cluster_name}_${local.controller_nodes[count.index].name}"
#   memory = 2048
#   vcpu   = 2

#   cpu {
#     mode = "host-passthrough"
#   }

#   disk {
#     volume_id = libvirt_volume.talos.id
#   }

#   network_interface {
#     network_name   = libvirt_network.cluster_net.name
#     wait_for_lease = true
#   }

#   console {
#     type        = "pty"
#     target_type = "serial"
#     target_port = "0"
#   }

#   graphics {
#     type = "vnc"
#     # listen_type = "none"
#     listen_type = "address"
#     # listen_port = 5900
#     # listen_addr = "0.0.0.0"
#     # autoport    = true
#   }
# }
