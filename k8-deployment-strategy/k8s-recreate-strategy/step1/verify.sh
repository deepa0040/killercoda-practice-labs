#!/bin/bash
kubectl -n strategy-lab get deploy web \
  -o jsonpath='{.spec.strategy.type} {.spec.replicas} {.spec.template.spec.containers[0].image} {.status.availableReplicas}' \
  | grep -qx 'Recreate 4 nginx:1.24 4'