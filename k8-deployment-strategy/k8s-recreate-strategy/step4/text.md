# Step 4: Inspect history and roll back

Look at the revision history (the CHANGE-CAUSE column comes from your annotations):

```
kubectl rollout history deployment/web
kubectl rollout history deployment/web --revision=1
```

Now roll back and confirm the image:

```
kubectl rollout history deployment/web
kubectl rollout undo deployment/web
kubectl rollout status deployment/web
kubectl rollout history deployment/web
kubectl get deployment web -o jsonpath='{.spec.template.spec.containers[0].image}{"\n"}'
```

The image should be `nginx:1.25` again. Rollback with Recreate also has downtime,
because it is just another Recreate rollout.

To go to a specific revision you would use
`kubectl rollout undo deployment/web --to-revision=<n>`.

Click **Check** when the rollback is done.