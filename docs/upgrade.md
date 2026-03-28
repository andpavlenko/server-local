# Upgrade system

## Upgrade Talos Linux

```sh
# Check version
talosctl get members

# Run upgrade
sh ./scripts/upgrade.sh
```

## Upgrade Kubernetes

```sh
# Check version
kubectl get nodes

# Run upgrade
talosctl upgrade-k8s --to 1.34.0 --nodes ${CONTROLLER_IP}
```
