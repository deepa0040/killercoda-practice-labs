# Step 3: Roll out v2 and see the downtime

Update the image, record the change, and watch the pods:

```
kubectl rollout history deployment/web
kubectl set image deployment/web nginx=nginx:1.26 && kubectl annotate deployment/web kubernetes.io/change-cause="v2: nginx 1.26" --overwrite && kubectl get pods -l app=web -w
```

**Observe:** all 3 old pods go `Terminating` *first*, then the new pods appear.

Press `Ctrl+C`, then wait for the rollout to finish:

```
kubectl rollout status deployment/web
kubectl rollout history deployment/web
```

Check the ReplicaSets (old one scaled to 0, new one at 3):

```
kubectl get rs -l app=web
```

Now see the gap in the probe log. Each line shows how many times in a row
a status code appeared:

```
kubectl logs probe | awk '{print $2}' | uniq -c
```

A run of `000` between the `200`s is the downtime Recreate causes.

Click **Check** when the rollout is complete.