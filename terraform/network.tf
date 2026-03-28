# see https://github.com/dmacvicar/terraform-provider-libvirt/blob/v0.8.3/website/docs/r/network.markdown
resource "libvirt_network" "cluster_net" {
  # name      = var.prefix
  name      = "cluster-net"
  mode      = "nat"
  domain    = var.cluster_domain
  addresses = [var.cluster_network]
  autostart = true

  dhcp {
    enabled = true
  }

  dns {
    enabled    = true
    local_only = false
  }
}

# resource "libvirt_network" "cluster_net" {
#   name      = "cluster-net"
#   mode      = "nat"
#   domain    = "talos"
#   addresses = ["10.0.10.0/24"]
#   autostart = true

#   dhcp {
#     enabled = true
#   }

#   dns {
#     enabled    = true
#     local_only = false
#   }
# }
