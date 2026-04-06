terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.100.0"
    }
  }
}

provider "proxmox" {
    endpoint  = var.proxmox_api_url
    # api_token = var.TF
    insecure = true

    ssh {
        agent = true
        username = var.ssh_user  # required when using api_token
    }
}