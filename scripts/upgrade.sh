#!/usr/bin/env bash
set -Eeuo pipefail

CONTROLLER_IP="10.0.10.76"
WORKER_IP=("10.0.10.90" "10.0.10.91" "10.0.10.92")
IMAGE="factory.talos.dev/metal-installer/ce4c980550dd2ab1b17bbf2b08801c7eb59418eafe8f279833297925d67c7515:v1.11.2"

for ip in "${CONTROLLER_IP[*]}"; do
    echo "Upgrade control plane node: $ip"

    talosctl upgrade --nodes $ip \
      --image $IMAGE \
      --wait --debug
    sleep 30
done

for ip in ${WORKER_IP[@]}; do
    echo "Upgrade worker node: $ip"

    talosctl upgrade --nodes $ip \
        --image $IMAGE \
        --wait --debug
    sleep 3
done
