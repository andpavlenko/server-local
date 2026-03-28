# Development server

```sh
# Install Gitlab
helm repo add gitlab https://charts.gitlab.io/
helm repo update
helm search repo gitlab/gitlab
helm search repo gitlab/gitlab --versions
# Show all values
# helm show values gitlab/gitlab > gitlab-values.yaml\
kubectl kustomize . --enable-helm

helm upgrade --install gitlab gitlab/gitlab --version 8.11.5 \
  --timeout 600s \
  --set certmanager-issuer.email=me@example.com \
  --values kubernetes/apps/devserver/gitlab/values.yaml
  # --set global.hosts.domain=example.com \
  # --set global.hosts.externalIP=10.10.10.10 \

helm uninstall gitlab --namespace default
```
