#!/bin/bash
# verify-lab1.sh

kubectl get pods -n kserve -o wide --kubeconfig /etc/rancher/k3s/k3s.yaml
kubectl get certificate -n kserve --kubeconfig /etc/rancher/k3s/k3s.yaml
#kubectl get endpoints kserve-webhook-server-service -n kserve --kubeconfig /etc/rancher/k3s/k3s.yaml

kubectl get endpointslice -n kserve -l kubernetes.io/service-name=kserve-webhook-server-service
free -h
