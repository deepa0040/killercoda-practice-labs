#!/bin/bash
[ "$(kubectl get deploy web -o jsonpath='{.spec.template.spec.containers[0].image} {.status.availableReplicas}')" = "nginx:1.25 3" ]