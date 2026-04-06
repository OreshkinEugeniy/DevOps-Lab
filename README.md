This is Infrastructure Lab project of Eugeniy Oreshkin
Target: Create lab-infrastructure with DevOps Tools

Scheme:
-ops-runner — Terraform, Ansible, kubectl, helm, GitLab Runner
-k3s-cp1 — control plane
-k3s-wk1 — worker
-k3s-wk2 — worker

Minimum for start:
-ops-runner — 2 vCPU / 2 GB / 20 GB
-k3s-cp1 — 2 vCPU / 4 GB / 30 GB
-k3s-wk1 — 2 vCPU / 4 GB / 30 GB
-k3s-wk2 — 2 vCPU / 4 GB / 30 GB

Total:
-8 vCPU
-14 GB RAM
-110 GB disk

Stack:
-terraform
-ansible
-k3s
-helm
-GitHub
-GitLab CI
-Docker
-Proxmox
-Prometheus/Grafana
-ELK

Order:
-Proxmox template
-Terraform creating 4 VM
-Ansible doing bootstrap
-Ansible installing k3s
-Install Helm
-Install monitoring
-Deploy demo app
-After installing ELK