# CKAD Practice - Configuration
# ConfigMaps, Secrets, SecurityContexts, Resource Limits, ServiceAccounts

# ============================================================
# Exercise 1: ConfigMap from literal values
# ============================================================
# Task: Create a ConfigMap named "app-config" in namespace "ckad" with:
#   DB_HOST=postgres
#   DB_PORT=5432
#   LOG_LEVEL=info
#
# Solution:
# kubectl create namespace ckad --dry-run=client -o yaml | kubectl apply -f -
# kubectl create configmap app-config --from-literal=DB_HOST=postgres --from-literal=DB_PORT=5432 --from-literal=LOG_LEVEL=info -n ckad

# ============================================================
# Exercise 2: ConfigMap from file
# ============================================================
# Task: Create a file called "app.properties" with some config, then create a ConfigMap from it.
#
# Solution:
# echo -e "color=blue\nmode=production" > app.properties
# kubectl create configmap file-config --from-file=app.properties -n ckad
# kubectl describe configmap file-config -n ckad

# ============================================================
# Exercise 3: Use ConfigMap in a Pod (env vars)
# ============================================================
# Task: Create a pod that uses the "app-config" ConfigMap as environment variables.
#
# Solution: Generate the YAML, then edit it:
# kubectl run config-pod --image=nginx:alpine --dry-run=client -o yaml -n ckad > config-pod.yaml
# Then add envFrom under the container spec:
#
# --- config-pod.yaml ---
# apiVersion: v1
# kind: Pod
# metadata:
#   name: config-pod
#   namespace: ckad
# spec:
#   containers:
#   - name: config-pod
#     image: nginx:alpine
#     envFrom:
#     - configMapRef:
#         name: app-config

# ============================================================
# Exercise 4: Secrets
# ============================================================
# Task: Create a Secret named "db-credentials" with:
#   username=admin
#   password=s3cret123
# Then create a pod that mounts it as a volume at /etc/db-creds
#
# Solution:
# kubectl create secret generic db-credentials --from-literal=username=admin --from-literal=password=s3cret123 -n ckad
#
# Then create the pod YAML:
# kubectl run secret-pod --image=nginx:alpine --dry-run=client -o yaml -n ckad > secret-pod.yaml
# Edit to add volume mount (see secret-pod-solution.yaml)

# ============================================================
# Exercise 5: SecurityContext
# ============================================================
# Task: Create a pod named "secure-pod" that:
#   - Runs as user ID 1000
#   - Runs as group ID 3000
#   - Has a read-only root filesystem
#   - Does NOT allow privilege escalation
#
# Solution: see secure-pod-solution.yaml

# ============================================================
# Exercise 6: Resource Requests and Limits
# ============================================================
# Task: Create a pod named "limited-pod" with:
#   - CPU request: 100m, CPU limit: 200m
#   - Memory request: 64Mi, Memory limit: 128Mi
#
# Solution:
# kubectl run limited-pod --image=nginx:alpine --dry-run=client -o yaml -n ckad > limited-pod.yaml
# Then edit to add resources (see limited-pod-solution.yaml)

# ============================================================
# Exercise 7: ServiceAccount
# ============================================================
# Task: 
#   a) Create a ServiceAccount named "app-sa" in ckad namespace
#   b) Create a pod that uses this ServiceAccount
#
# Solution:
# kubectl create serviceaccount app-sa -n ckad
# kubectl run sa-pod --image=nginx:alpine --serviceaccount=app-sa --dry-run=client -o yaml -n ckad
