#!/bin/bash
[ "$(kubectl get deploy web -o jsonpath='{.spec.strategy.type} {.status.availableReplicas} {.spec.template.spec.containers[0].image}')" = "Recreate 3 nginx:1.25" ] \
  && kubectl get svc web >/dev/null 2>&1 \
  && [ "$(kubectl get deploy web -o jsonpath='{.metadata.annotations.kubernetes\.io/change-cause}')" = "v1: nginx 1.25" ]