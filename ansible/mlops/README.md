

# lab setup
- controler node:
  - k3s server, cert-manager, kserve-controller-manager, Argo-CD
- worker1:
  - role=inference-host (echo-smoke/lightweight test)
- worker2:
  - curl/load-gen client, cilium-cli checks, no-hubble ui if node has low resource
- worker3:
  - failover/canary/scratch

# things to remember
- keep cert-manager, kserve-controller-manager, and Argo cd on controller
  node so worker-02, worker-03 stay clean.

  

