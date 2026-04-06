resource "proxmox_virtual_environment_vm" "ubuntu_clone" {
    for_each = var.vms
    name      = each.key
    node_name = var.proxmox_node
    vm_id = each.value.vmid

    clone {
        vm_id = var.template_vmid
    }

    cpu {
        cores = each.value.cpu
    }

    memory {
        dedicated = each.value.memory
    }

    disk {
    datastore_id = var.storage
    interface    = "virtio0"
    size         = each.value.disk
  }

    initialization {
        ip_config {
            ipv4 {
                address = "${each.value.ip}/24"
                gateway = var.gateway
            }
        }

        dns {
            servers = var.dns_servers
            domain = var.domain
        }

        user_account {
            username = var.ssh_user
            keys     = [var.ssh_public_key]
        }

    }

    network_device {
        bridge = var.bridge
    }

}
  