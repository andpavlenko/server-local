# see https://github.com/hashicorp/terraform
terraform {
  required_version = ">= 1.12.1"
  required_providers {
    # see https://registry.terraform.io/providers/dmacvicar/libvirt
    # see https://github.com/dmacvicar/terraform-provider-libvirt
    libvirt = {
      source  = "dmacvicar/libvirt"
      version = "0.8.3"
    }
  }
}
