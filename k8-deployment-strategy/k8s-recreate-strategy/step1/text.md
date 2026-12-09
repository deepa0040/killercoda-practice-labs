# Step 1: Create the Deployment and Service

Create `recreate-demo.yaml`:

```
cat > recreate-demo.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
spec:
  replicas: 3
  strategy:
    type: Recreate
  selector:
    matchLabels:
      app: web
  template:
    metadata:
      labels:
        app: web
    spec:
      containers:
      - name: nginx
        image: nginx:1.25
        ports:
        - containerPort: 80
        readinessProbe:
          httpGet:
            path: /
            port: 80
          initialDelaySeconds: 2
          periodSeconds: 2
---
apiVersion: v1
kind: Service
metadata:
  name: web
spec:
  selector:
    app: web
  ports:
  - port: 80
    targetPort: 80
EOF
```

Apply it and record why this revision exists:

```
kubectl apply -f recreate-demo.yaml
kubectl rollout history deployment/web
kubectl annotate deployment/web kubernetes.io/change-cause="v1: nginx 1.25"
kubectl rollout history deployment/web
kubectl get pods -l app=web
```

Note: 
- `kubectl annotate` Adds metadata annotations to a Kubernetes resource.
- The kubernetes.io/change-cause annotation is commonly used to record why a deployment change was made.
- The `--overwrite flag` is needed if the annotation already exists and you want to update its value.

When all 3 pods are `Running`, click **Check**.

```
kubectl get pods -l app=web
```