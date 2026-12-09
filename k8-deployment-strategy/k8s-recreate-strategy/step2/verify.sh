#!/bin/bash
kubectl -n strategy-lab get deploy web \
  -o jsonpath='{.spec.strategy.type} {.spec.template.spec.containers[0].image} {.status.availableReplicas}' \
  | grep -qx 'Recreate nginx:1.25 4'