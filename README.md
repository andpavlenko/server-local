# server.local

[![Talos](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.turbo.ac%2Ftalos_version&style=for-the-badge&logo=talos&logoColor=white&color=blue&label=%20)](https://talos.dev)&nbsp;&nbsp;
[![Kubernetes](https://img.shields.io/endpoint?url=https%3A%2F%2Fkromgo.turbo.ac%2Fkubernetes_version&style=for-the-badge&logo=kubernetes&logoColor=white&color=blue&label=%20)](https://kubernetes.io)&nbsp;&nbsp;
<!-- [![Renovate](https://img.shields.io/github/actions/workflow/status/andpavlenko/server-local/renovate.yaml?branch=main&label=&logo=renovatebot&style=for-the-badge&color=blue)](https://github.com/andpavlenko/server-local/actions/ -->

---

TODO: Apply sops for secrets.yaml

---

My pet project for homelab server based at Arch Linux as standalone hypervisor and use modern tools for IaC deployment.

Use [home-lance](https://github.com/andpavlenko/home-lance) repository for useful home directory setup.

## Current stack

- Terraform
- Libvirt
- Talos Linux
- Kubernetes (k8s)

## CLI commands

```sh
# Create Libvirt default pool for VM images storage
sudo virsh pool-define-as default --type dir --target /var/lib/libvirt/images
sudo virsh pool-autostart default
sudo virsh pool-start default

# Create Libvirt pool for ISO images storage
sudo bash <<EOF
mkdir -p /var/lib/libvirt/iso
chown -R root:root /var/lib/libvirt/iso
chmod 755 /var/lib/libvirt/iso
EOF

virsh pool-define-as --name iso --type dir --target /var/lib/libvirt/iso
virsh pool-autostart iso
virsh pool-start iso
```

```sh
# Setup tools end environment
git clone ...
cd server-local
# mise env set GOOGLE_CLOUD_PROJECT or GOOGLE_CLOUD_PROJECT_ID
mise install
```

```sh
# Deploy VDS
terraform plan
terraform apply
```

```sh
# Useful commands for Talos Linux
talosctl get link,address,route
talosctl dashboard

# Useful commands for Kubernetes
kubectl get all -A
k9s

kubectl config current-context
kubectl get nodes
kubectl run -it --rm --restart=Never debug --image=alpine:latest -- sh

kubectl run nginx-deployment --image=nginx:1.29-alpine pod/nginx-deployment created
kubectl describe pods
```

```sh
helm plugin install https://github.com/vbehar/helm-outdated --verify=false

# Install CNI Cilium
helm repo add cilium https://helm.cilium.io/
helm repo update
helm search repo cilium/cilium --versions

helm uninstall cilium --namespace kube-system

# Install/Upgrade CNI Cilium
helm upgrade --install cilium cilium/cilium --version 1.17.10 \
    --namespace kube-system \
    --set k8sServiceHost=${CONTROLLER_IP} \
    --values kubernetes/networking/cilium/values.yaml

cilium status

# Port forward to Hubble
kubectl -n kube-system port-forward --address 0.0.0.0 svc/hubble-ui 12000:80
```

```sh
# Install Metrics Server
helm repo add metrics-server https://kubernetes-sigs.github.io/metrics-server/
helm repo update
helm search repo metrics-server --versions

# Install/Upgrade Metrics Server
helm upgrade --install metrics-server metrics-server/metrics-server \
  --namespace kube-system \
  --set args={--kubelet-insecure-tls}

helm uninstall metrics-server --namespace kube-system
```

```sh
# Install Traefic Ingress Controller
helm repo add traefik https://traefik.github.io/charts
helm repo update

helm upgrade --install traefik traefik/traefik --version 20.1.0 \
  --namespace traefik \
  --create-namespace \
  --values traefik/values.yaml

helm uninstall traefik --namespace traefik

kubectl port-forward --address 0.0.0.0 \
  $(kubectl get pods -n traefik -l "app.kubernetes.io/name=traefik" -o name | head -n 1) \
  --namespace traefik 9000:9000
```

---

## <img src="https://fonts.gstatic.com/s/e/notoemoji/latest/2699_fe0f/512.gif" alt="⚙" width="20" height="20"> Hardware

<details>
  <summary>Click here to see my server rack</summary>

  Somtimes image will be here...
</details>

- Hypervisor: Arch Linux
- Hardware:

| Cpu                           | Ram  | Disk        | Description
|-------------------------------|------|-------------|---------------------------------|
| Intel Core i7-4790K x 1 (4/8) | 32GB | 512GB NVME  | OS                              |
|                               |      | 3TB HDD     | Btrfs /mnt/storage              |
|                               |      | 2TB HDD     | Btrfs /mnt/storage              |
|                               |      | 1TB HDD     | Btrfs /mnt/backup               |

---

## <img src="https://fonts.gstatic.com/s/e/notoemoji/latest/1f31f/512.gif" alt="🌟" width="20" height="20"> Stargazers

<div align="center">

<a href="https://star-history.com/#andpavlenko/server-local&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=andpavlenko/server-local&type=Date&theme=dark" />
    <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=andpavlenko/server-local&type=Date" />
    <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=andpavlenko/server-local&type=Date" />
  </picture>
</a>

</div>
