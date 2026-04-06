# Глобальные переменные:
# proxmox_api_url
# proxmox_node_vmid
# storage
# bridge
# template_vmid
# gateway
# dns_servers
# domain
# ssh_user
# ssh_public_key

# VM-объект:
# vmid
# name
# ip
# cpu
# memory
# disk

#=============GLOBAL_VARIABELS==================

variable "proxmox_api_url" {
    type = string
    sensitive = true
}

variable "ssh_public_key" {
    type = string
    sensitive = true
}



variable "proxmox_node" {
    type = string
    default = "proxmox"
}

variable "storage" {
    type = string
    default = "OTUS"
}

variable "bridge" {
    type = string
    default = "vmbr200"
}

variable "template_vmid" {
    type = number
    default = 1000
}

variable "gateway" {
    type = string
    default = "172.16.30.1"
}

variable "dns_servers" {
    type = list(string)
    default = ["1.1.1.1", "8.8.4.4"]
}

variable "domain" {
    type = string
    default = "lab.local"
}

variable "ssh_user" {
    type = string
    default = "ubuntu"
}



variable "vms" {
    type = map(object({
        vmid = number
        ip = string
        cpu = number
        memory = number
        disk = number 
    }))
       
}



# variable "vmid" {
#     type = string
#     default = ""
# }

# variable "name" {
#     type = string
#     default = ""
# }

# variable "ip" {
#     type = string
#     default = ""
# }

# variable "cpu" {
#     type = string
#     default = ""
# }

# variable "memory" {
#     type = string
#     default = ""
# }

# variable "disk" {
#     type = string
#     default = ""
# }