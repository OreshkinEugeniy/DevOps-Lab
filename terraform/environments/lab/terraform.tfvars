proxmox_node = "proxmox"
storage = "OTUS"
bridge = "vmbr200"
template_vmid = 1000
gateway = "172.16.30.1"
dns_servers = ["1.1.1.1", "8.8.4.4"]
domain = "lab.local"
ssh_user = "ubuntu"



vms = {
    k3s-cp1 = {
        vmid = 9010
        ip = "172.16.30.10"
        cpu = 2
        memory = 4096
        disk = 30 
    }
    k3s-wk1 = {
        vmid = 9011
        ip = "172.16.30.11"
        cpu = 2
        memory = 4096
        disk = 30 
    }
    k3s-wk2 = {
        vmid = 9012
        ip = "172.16.30.12"
        cpu = 2
        memory = 4096
        disk = 30 
    }
    ops-runner = {
        vmid = 9020
        ip = "172.16.30.20"
        cpu = 2
        memory = 2048
        disk = 20 
    }
}