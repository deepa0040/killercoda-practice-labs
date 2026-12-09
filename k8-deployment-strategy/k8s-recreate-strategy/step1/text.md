# Step 1: Create a Recreate deployment

A namespace called `strategy-lab` already exists.

```
kubectl get ns
```

**Task:** create a deployment named `web` in `strategy-lab` with:
- image `nginx:1.24`
- `4` replicas
- strategy type `Recreate`

Hint: generate a YAML skeleton, then edit it.

```
kubectl create deployment web --image=nginx:1.24 --replicas=4 -n strategy-lab --dry-run=client -o yaml > web.yaml
```

Add this under `spec:` (same level as `replicas`), then apply the file:

```
  strategy:
    type: Recreate
````


Wait until all 4 pods are `Running`, then click **Check**.
