#!/bin/bash
# set_kubeconfig.sh

echo "KUBECONFIG=${KUBECONFIG:-<unset>} HELM_KUBECONFIG=${HELM_KUBECONFIG:-<unset>}"
ls -la ~/.kube/config /etc/rancher/k3s/k3s.yaml 2>/dev/null
which -a helm

# the following is much more imp
cp /etc/rancher/k3s/k3s.yaml ~/.kube/config
chown masum:masum ~/.kube/config

