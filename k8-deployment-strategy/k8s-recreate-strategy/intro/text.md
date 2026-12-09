# Deployment Strategy: Recreate

With the **Recreate** strategy, Kubernetes first terminates **all** old pods,
and only then creates the new ones.

- Pro: old and new versions never run at the same time
- Con: there is a window with **zero running pods** (downtime)

In this lab you will create a Recreate deployment, update it, watch the
downtime happen, and roll back.