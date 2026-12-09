# Lab 1: Recreate Deployment Strategy + Rollback

**Time:** ~15 min

**Goal:** See how `Recreate` works (all old pods die before new ones start, so there is downtime), then roll back, including from a broken release.

You will:
1. Deploy a 3-replica nginx app behind a Service
2. Run a probe that hits the Service continuously
3. Roll out a new version and watch the downtime
4. Roll back, then break the app on purpose and recover