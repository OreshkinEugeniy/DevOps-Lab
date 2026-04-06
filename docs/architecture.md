Proxmox: 10.1.0.162:8006
Proxmox_API:
proxmox_main_node_name: proxmox
Storage: OTUS
bridge: vmbr200
lab network: 172.16.30.0/24
домен: lab.local

VM template: Ubuntu2404-cloud-init-template (VMID 1000)

VMs:
(VMID 9010) 172.16.30.10 — k3s-cp1 - 2 vCPU / 4 GB / 30 GB
(VMID 9011) 172.16.30.11 — k3s-wk1 - 2 vCPU / 4 GB / 30 GB
(VMID 9012) 172.16.30.12 — k3s-wk2 - 2 vCPU / 4 GB / 30 GB
(VMID 9020) 172.16.30.20 — ops-runner - 2 vCPU / 2 GB / 20 GB


Terraform

Отвечает за:

создание VM в Proxmox
clone из template 8888
VMID
CPU / RAM / disk
bridge
cloud-init параметры
Ansible

Отвечает за:

пакеты
hostname-тюнинг, если нужно
users / sudo / ssh hardening
netplan только если понадобится что-то сложнее
установка k3s
установка helm/kubectl
monitoring/logging/app
