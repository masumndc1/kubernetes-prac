#!/bin/bash
# kserve.sh

export KSERVE_VERSION=v0.21.0
export KUBECONFIG=~/.kube/config
export HELM_KUBECONFIG="${KUBECONFIG}"

helm install kserve-crd oci://ghcr.io/kserve/charts/kserve-crd \
  --kubeconfig /etc/rancher/k3s/k3s.yaml \
  --version "${KSERVE_VERSION}"

helm install kserve-resources oci://ghcr.io/kserve/charts/kserve-resources \
  --kubeconfig /etc/rancher/k3s/k3s.yaml \
  --namespace kserve \
  --create-namespace \
  --version "${KSERVE_VERSION}" \
  --set kserve.controller.deploymentMode=RawDeployment \
  --wait
