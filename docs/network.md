Proxmox: 10.1.0.162:8006
bridge: vmbr200
lab network: 172.16.30.0/24
домен: lab.local
VMs:
172.16.30.10 — k3s-cp1 (VMID 9000)
172.16.30.11 — k3s-wk1
172.16.30.12 — k3s-wk2
172.16.30.20 — ops-runner
VM template: ubuntu2404-cloud-init-template (VMID 1000)