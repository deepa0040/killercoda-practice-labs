# Done!

Recreate summary:
- All old pods are killed first, then new ones start
- Downtime between versions is expected
- Good for apps that can't run two versions at once (e.g. DB schema changes)
- Set it with `spec.strategy.type: Recreate`

Next up: RollingUpdate, Blue/Green and Canary.