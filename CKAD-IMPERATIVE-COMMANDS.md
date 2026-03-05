# CKAD Imperative Commands Cheatsheet

> **SPEED IS EVERYTHING** in the CKAD exam. Master these to save time.
> The pattern: generate YAML with `--dry-run=client -o yaml`, edit, then apply.

---

## Setup (do this first in the exam!)

```bash
alias k=kubectl
export do="--dry-run=client -o yaml"
# Now you can: k run nginx --image=nginx $do > pod.yaml
```

---

## Pods

```bash
# Create a pod
kubectl run nginx --image=nginx:alpine

# Create pod with labels
kubectl run nginx --image=nginx:alpine -l app=web,tier=frontend

# Create pod with port
kubectl run nginx --image=nginx:alpine --port=80

# Create pod with command
kubectl run busybox --image=busybox --command -- sh -c "sleep 3600"

# Create pod with args
kubectl run busybox --image=busybox -- sleep 3600

# Create pod with env vars
kubectl run nginx --image=nginx --env="APP_ENV=prod" --env="LOG_LEVEL=info"

# Generate pod YAML (DON'T create it)
kubectl run nginx --image=nginx --dry-run=client -o yaml > pod.yaml

# Create temporary pod for testing (auto-deletes when done)
kubectl run tmp --image=busybox:1.36 -it --rm -- sh
```

---

## Deployments

```bash
# Create deployment
kubectl create deployment web --image=nginx:alpine --replicas=3

# Generate deployment YAML
kubectl create deployment web --image=nginx:alpine --replicas=3 --dry-run=client -o yaml > deploy.yaml

# Scale
kubectl scale deployment web --replicas=5

# Update image
kubectl set image deployment/web nginx=nginx:1.27

# Rollout
kubectl rollout status deployment/web
kubectl rollout history deployment/web
kubectl rollout undo deployment/web
kubectl rollout undo deployment/web --to-revision=2
```

---

## Services

```bash
# Expose deployment as ClusterIP
kubectl expose deployment web --port=80 --target-port=8080

# Expose as NodePort
kubectl expose deployment web --port=80 --type=NodePort

# Expose pod directly
kubectl expose pod nginx --port=80 --name=nginx-svc

# Create service YAML
kubectl create service clusterip my-svc --tcp=80:8080 --dry-run=client -o yaml
```

---

## ConfigMaps

```bash
# From literals
kubectl create configmap myconfig --from-literal=key1=val1 --from-literal=key2=val2

# From file
kubectl create configmap myconfig --from-file=config.txt

# From env file
kubectl create configmap myconfig --from-env-file=app.env
```

---

## Secrets

```bash
# Generic secret
kubectl create secret generic mysecret --from-literal=user=admin --from-literal=pass=s3cret

# From file
kubectl create secret generic mysecret --from-file=ssh-key=id_rsa
```

---

## Jobs & CronJobs

```bash
# Job
kubectl create job myjob --image=busybox -- echo "hello"

# CronJob (every 5 mins)
kubectl create cronjob mycron --image=busybox --schedule="*/5 * * * *" -- echo "tick"
```

---

## ServiceAccounts

```bash
kubectl create serviceaccount mysa
```

---

## Namespaces

```bash
kubectl create namespace myns

# Set default namespace for all commands
kubectl config set-context --current --namespace=myns
```

---

## Ingress

```bash
kubectl create ingress myingress --rule="host.com/path=service:80"
```

---

## Useful Flags

| Flag | Purpose |
|---|---|
| `--dry-run=client -o yaml` | Generate YAML without creating |
| `-o yaml` / `-o json` / `-o wide` | Output formats |
| `-o jsonpath='{.metadata.name}'` | Extract specific fields |
| `-l app=web` | Filter by label |
| `--show-labels` | Show labels in output |
| `-A` or `--all-namespaces` | All namespaces |
| `-w` or `--watch` | Watch for changes |
| `--sort-by='.metadata.creationTimestamp'` | Sort output |
| `--sort-by='.status.containerStatuses[0].restartCount'` | Sort by restarts |

---

## Quick Reference (kubectl explain)

Built-in docs — use this instead of searching the web:

```bash
kubectl explain pod.spec.containers.livenessProbe
kubectl explain deployment.spec.strategy
kubectl explain job.spec
kubectl explain cronjob.spec.schedule
kubectl explain networkpolicy.spec
```

---

## Common Exam Pattern

```
1. Generate YAML:    kubectl run/create ... --dry-run=client -o yaml > resource.yaml
2. Edit YAML:        vim resource.yaml
3. Apply:            kubectl apply -f resource.yaml
4. Verify:           kubectl get/describe <resource>
```
