#!/bin/bash
IMG=$(kubectl get deploy web -o jsonpath='{.spec.template.spec.containers[0].image}')
AVAIL=$(kubectl get deploy web -o jsonpath='{.status.availableReplicas}')
[ "$IMG" = "nginx:does-not-exist" ] && { [ -z "$AVAIL" ] || [ "$AVAIL" = "0" ]; }