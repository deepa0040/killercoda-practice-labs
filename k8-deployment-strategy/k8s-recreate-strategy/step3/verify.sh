#!/bin/bash
kubectl -n strategy-lab get deploy web \
  -o jsonpath='{.spec.template.spec.containers[0].image} {.status.availableReplicas}' \
  | grep -qx 'nginx:1.24 4'