# Install Talos Linux and deploy Kubernetes K8S

```sh
cd talos
talosctl gen secrets -o secrets.yaml

export CONTROLLER_IP="10.0.10.76"
export WORKER_IP=("10.0.10.90" "10.0.10.91" "10.0.10.92")

talosctl gen config --kubernetes-version 1.31.4 --with-secrets secrets.yaml cluster-k8s https://${CONTROLLER_IP}:6443 --config-patch @patch.yaml
talosctl apply-config --insecure --nodes ${CONTROLLER_IP} --file ./controlplane.yaml
talosctl bootstrap --nodes ${CONTROLLER_IP} --endpoints ${CONTROLLER_IP} --talosconfig=./talosconfig

talosctl kubeconfig kubeconfig --nodes ${CONTROLLER_IP} --endpoints ${CONTROLLER_IP} --talosconfig ./talosconfig

# Set default endpoint or use option --endpoints
talosctl config endpoint ${CONTROLLER_IP}
# Set default node or use option --nodes
talosctl config node ${WORKER_IP_0}
talosctl config info

# talosctl --talosconfig <...> or set variable 'TALOSCONFIG'
export TALOSCONFIG=~/Projects/terraform-talos-k8s/talos/talosconfig
# kubectl --kubeconfig <...> or set variable 'KUBECONFIG'
export KUBECONFIG=~/Projects/terraform-talos-k8s/talos/kubeconfig

TALOSCONFIG="{{config_root}}/talos/talosconfig"
KUBECONFIG="{{config_root}}/talos/kubeconfig"

for ip in "${WORKER_IP[@]}"; do
    echo "Applying config to worker node: $ip"
    talosctl apply-config --insecure --nodes ${ip} --file worker.yaml
done
```
