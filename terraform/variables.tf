# # see https://github.com/siderolabs/talos/releases
# # see https://www.talos.dev/v1.10/introduction/support-matrix/
# variable "talos_version" {
#   type = string
#   # renovate: datasource=github-releases depName=siderolabs/talos
#   default = "1.10.6"
#   validation {
#     condition     = can(regex("^\\d+(\\.\\d+)+", var.talos_version))
#     error_message = "Must be a version number."
#   }
# }

# # see https://github.com/siderolabs/kubelet/pkgs/container/kubelet
# # see https://www.talos.dev/v1.10/introduction/support-matrix/
# variable "kubernetes_version" {
#   type = string
#   # renovate: datasource=github-releases depName=siderolabs/kubelet
#   default = "1.33.3"
#   validation {
#     condition     = can(regex("^\\d+(\\.\\d+)+", var.kubernetes_version))
#     error_message = "Must be a version number."
#   }
# }

variable "cluster_name" {
  description = "A name to provide for the Talos cluster"
  type        = string
  default     = "cluster_k3s"
}

variable "cluster_domain" {
  description = "The DNS domain of the cluster nodes"
  type        = string
  default     = "talos.local"
}

variable "cluster_network" {
  description = "The IP network of the cluster nodes"
  type        = string
  default     = "10.0.10.0/24"
}

variable "cluster_node_network_first_controller_hostnum" {
  description = "The hostnum of the first controller host"
  type        = number
  default     = 80
}

variable "cluster_node_network_first_worker_hostnum" {
  description = "The hostnum of the first worker host"
  type        = number
  default     = 90
}

variable "controller_count" {
  type    = number
  default = 1
  validation {
    condition     = var.controller_count >= 1
    error_message = "Must be one or more."
  }
}

variable "worker_count" {
  type    = number
  default = 3
  validation {
    condition     = var.worker_count >= 1
    error_message = "Must be one or more."
  }
}

variable "cluster_base_image" {
  description = "Path to Talos RAW image file"
  type        = string
  # default = "talos-metal-amd64.qcow2"
  default = "/home/lance/Projects/terraform-talos-k8s/metal-amd64.raw"
  # validation {
  #   condition     = can(regex(".+\\.qcow2+$", var.talos_libvirt_base_volume_name))
  #   error_message = "Must be a name with a .qcow2 extension."
  # }
}

# variable "prefix" {
#   type    = string
#   default = "cluster"
# }

