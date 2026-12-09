#!/bin/bash
[ "$(kubectl get pod probe -o jsonpath='{.status.phase}' 2>/dev/null)" = "Running" ] \
  && kubectl logs probe 2>/dev/null | grep -q ' 200$'