# Done!

## Takeaways

| Point | Recreate |
|---|---|
| Old and new versions run together? | No |
| Downtime during deploy? | Yes |
| Downtime during rollback? | Yes |
| Bad release impact | Full outage until rollback |
| Good for | Dev/test, apps that can't run two versions at once (schema changes, singleton workers) |


## Cleanup

```
kubectl delete -f recreate-demo.yaml
kubectl delete pod probe
```