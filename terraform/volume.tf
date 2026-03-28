resource "libvirt_volume" "talos_raw" {
  name   = "talos-metal-amd64"
  source = var.cluster_base_image
}

resource "libvirt_volume" "talos_controller" {
  count          = var.controller_count
  name           = "${var.cluster_name}_talos_controller_${count.index}"
  base_volume_id = libvirt_volume.talos_raw.id
  size           = 10 * 1024 * 1024 * 1024 # 10GiB
}

# see https://github.com/dmacvicar/terraform-provider-libvirt/blob/v0.8.3/website/docs/r/volume.html.markdown
resource "libvirt_volume" "controller" {
  count = var.controller_count
  name  = "${var.cluster_name}_controller_${count.index}"
  size  = 20 * 1024 * 1024 * 1024 # 20GiB
}

resource "libvirt_volume" "talos_worker" {
  count          = var.worker_count
  name           = "${var.cluster_name}_talos_worker_${count.index}"
  base_volume_id = libvirt_volume.talos_raw.id
  size           = 10 * 1024 * 1024 * 1024 # 10GiB
}

# see https://github.com/dmacvicar/terraform-provider-libvirt/blob/v0.8.3/website/docs/r/volume.html.markdown
resource "libvirt_volume" "worker" {
  count = var.worker_count
  name  = "${var.cluster_name}_worker_${count.index}"
  size  = 20 * 1024 * 1024 * 1024 # 20GiB
}
