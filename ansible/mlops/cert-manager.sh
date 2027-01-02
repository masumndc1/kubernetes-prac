#!/bin/bash
 
helm repo add jetstack https://charts.jetstack.io --force-update
helm repo update

helm install cert-manager oci://quay.io/jetstack/charts/cert-manager \
  --namespace cert-manager \
  --create-namespace \
  --version v1.22.0 \
  --set crds.enabled=true \
  --set nodeSelector.role=platform \
  --set webhook.nodeSelector.role=platform \
  --set cainjector.nodeSelector.role=platform \
  --wait
