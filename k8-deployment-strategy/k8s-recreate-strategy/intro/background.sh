#!/bin/bash
until kubectl get nodes 2>/dev/null | grep -q " Ready"; do sleep 2; done
kubectl -n kube-system rollout status deployment/coredns --timeout=180s
touch /tmp/finished