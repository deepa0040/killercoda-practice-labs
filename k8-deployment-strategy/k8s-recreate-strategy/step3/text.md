# Step 3: Roll back

Version 1.25 turned out to be a bad idea. Check the history, then roll back:

```
kubectl rollout history deployment/web -n strategy-lab
```{{exec}}


**Task:** roll the deployment back to the previous version and wait until all 4 pods are ready.