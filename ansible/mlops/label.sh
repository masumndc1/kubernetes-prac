#!bin/bash

kubectl label node lap-t460s role=platform --overwrite
kubectl label node worker1-t460s role=inference-host --overwrite
kubectl label node worker2-t460s role=workload --overwrite
kubectl label node worker3-t460s role=workload --overwrite
