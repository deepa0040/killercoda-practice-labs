# Step 2: Start a traffic probe

To see downtime, we need something hitting the Service all the time.
This pod curls `http://web` every half second and prints the time and HTTP code
(`000` means the request failed):

```
kubectl run probe --image=curlimages/curl --restart=Never -- sh -c 'while true; do code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 1 http://web); echo "$(date +%T) $code"; sleep 0.5; done'
```

Wait for it to run, then look at its log. You should see `200` lines:

```
kubectl get pod probe
kubectl logs probe --tail=5
```

Leave the probe running and click **Check**.