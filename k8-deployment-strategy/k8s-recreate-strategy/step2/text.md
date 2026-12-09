# Step 2: Update and watch the downtime

**Task:** update the image to `nginx:1.25` and watch the pods while it rolls out:

```
kubectl set image deployment/web nginx=nginx:1.25 -n strategy-lab && kubectl get pods -n strategy-lab -w
```

Notice that **all 4 old pods go to Terminating before any new pod starts**.
Press `Ctrl+C` to stop watching, then check the ReplicaSets:

```
kubectl get rs -n strategy-lab
```{{exec}}

The old ReplicaSet should show 0 pods, the new one 4.

Click **Check** when the rollout is complete.