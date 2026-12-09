# Step 5: Break it on purpose

This is the real danger of Recreate. Deploy an image that does not exist:

```
kubectl rollout history deployment/web
kubectl set image deployment/web nginx=nginx:does-not-exist
kubectl annotate deployment/web kubernetes.io/change-cause="v3: bad image" --overwrite
kubectl rollout history deployment/web
kubectl get pods -l app=web -w
```

**Observe:** the old pods are already gone and the new ones are stuck in
`ErrImagePull` / `ImagePullBackOff`. That is a **full outage**. Unlike
RollingUpdate, nothing healthy is left serving traffic.

Confirm it from the probe:

```
kubectl logs probe --tail=5
```

Every recent line should end in `000`. Click **Check**.