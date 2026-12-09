#!/bin/bash
until kubectl get nodes 2>/dev/null | grep -q " Ready"; do sleep 2; done
kubectl create namespace strategy-lab
touch /tmp/finished