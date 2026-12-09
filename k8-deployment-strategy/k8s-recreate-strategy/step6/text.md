# Step 6: Recover from the bad release

Roll back to the last good version:

```
kubectl rollout history deployment/web
kubectl rollout undo deployment/web
kubectl rollout status deployment/web
kubectl rollout history deployment/web

```

Check that traffic is flowing again:

```
kubectl logs probe --tail=5
```

You should see `200` again. Click **Check**.
