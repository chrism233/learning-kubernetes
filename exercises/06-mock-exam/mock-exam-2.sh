# CKAD Mock Exam 2 — Harder than Mock Exam 1
# Set a timer for 2 hours. Use kubernetes.io/docs as reference.
# Passing = 66%+ (10/15 questions correct)

# Setup:
# kubectl create namespace exam2
# kubectl config set-context --current --namespace=exam2

# ============================================================
# Q1 (4 min) — Pod with volume
# ============================================================
# Create a pod named "vol-pod" with:
#   - Image: nginx:alpine
#   - An emptyDir volume named "cache" mounted at /tmp/cache
#   - Label: app=vol-pod
#   - Resource requests: cpu=50m, memory=32Mi

# ============================================================
# Q2 (6 min) — Multi-container sidecar
# ============================================================
# Create a pod named "logger-pod" with two containers:
#   Container 1: name=app, image=nginx:alpine
#     Mounts emptyDir "logs" at /var/log/nginx
#   Container 2: name=sidecar, image=busybox:1.36
#     command: ['sh', '-c', 'tail -f /logs/access.log']
#     Mounts same emptyDir "logs" at /logs

# ============================================================
# Q3 (5 min) — Init container
# ============================================================
# Create a pod named "init-pod" with:
#   Init container: name=setup, image=busybox:1.36
#     command: ['sh', '-c', 'wget -O /data/index.html http://kubernetes.io']
#     (It's OK if this fails because of networking — focus on the YAML structure)
#     Mounts volume at /data
#   Main container: nginx:alpine
#     Mounts same volume at /usr/share/nginx/html

# ============================================================
# Q4 (4 min) — ConfigMap + Secret in one pod
# ============================================================
# a) Create ConfigMap "q4-config": APP_MODE=production, LOG_LEVEL=warn
# b) Create Secret "q4-secret": DB_PASSWORD=exam-pass-123
# c) Create pod "q4-pod" (nginx:alpine) that:
#    - Loads ConfigMap as env vars (envFrom)
#    - Mounts Secret as volume at /etc/secrets

# ============================================================
# Q5 (5 min) — CronJob with specific requirements
# ============================================================
# Create a CronJob named "log-cleanup" that:
#   - Runs every day at midnight (0 0 * * *)
#   - Uses busybox:1.36
#   - command: ['sh', '-c', 'echo "Cleaning logs at $(date)"']
#   - successfulJobsHistoryLimit: 3
#   - failedJobsHistoryLimit: 1
#   - activeDeadlineSeconds: 30 (on the Job template)
#   - restartPolicy: Never

# ============================================================
# Q6 (6 min) — NetworkPolicy
# ============================================================
# Create a NetworkPolicy named "db-policy" that:
#   - Applies to pods with label "role=db"
#   - Only allows ingress from pods with label "role=api" on port 5432
#   - Only allows ingress from namespace with label "env=production"
#   - Denies all other ingress

# ============================================================
# Q7 (5 min) — SecurityContext
# ============================================================
# Create a pod named "secure-app" with:
#   - Image: nginx:alpine
#   - Pod-level: runAsUser=1000, runAsGroup=3000, fsGroup=2000
#   - Container-level: readOnlyRootFilesystem=true, allowPrivilegeEscalation=false
#   - Volume: emptyDir mounted at /tmp (writable area since root is read-only)
#   - Volume: emptyDir mounted at /var/cache/nginx
#   - Volume: emptyDir mounted at /var/run

# ============================================================
# Q8 (4 min) — Rolling update strategy
# ============================================================
# Create a deployment "rolling-app" with:
#   - Image: nginx:1.26-alpine, 4 replicas
#   - Strategy: RollingUpdate, maxSurge=2, maxUnavailable=1
# Then:
#   - Update image to nginx:1.27-alpine
#   - Record the change
#   - Check rollout history

# ============================================================
# Q9 (5 min) — PV and PVC
# ============================================================
# a) Create PV "exam-pv": 2Gi, ReadWriteOnce, hostPath=/mnt/exam, storageClass=exam
# b) Create PVC "exam-pvc": request 1Gi, ReadWriteOnce, storageClass=exam
# c) Create pod "pv-user" that mounts exam-pvc at /data
# d) Verify the PV status is "Bound"

# ============================================================
# Q10 (4 min) — Service and endpoint verification
# ============================================================
# a) Create deployment "endpoint-test" with image=nginx:alpine, 3 replicas, label app=ep-test
# b) Create ClusterIP service "ep-test-svc" targeting port 80
# c) Verify endpoints: kubectl get endpoints ep-test-svc
# d) DNS test: kubectl run dns-check --image=busybox:1.36 -it --rm -- nslookup ep-test-svc.exam2.svc.cluster.local

# ============================================================
# Q11 (5 min) — Ingress
# ============================================================
# Create an Ingress named "exam-ingress" that:
#   - Host: exam.local
#   - Path / → service "frontend" port 80
#   - Path /api → service "backend" port 8080
#   - Annotation: nginx.ingress.io/rewrite-target: /

# ============================================================
# Q12 (4 min) — Helm
# ============================================================
# a) Add the bitnami repo if not already added
# b) Install bitnami/redis with release name "my-cache" in namespace exam2
#    with set: replica.replicaCount=0 (standalone mode)
# c) List the helm release
# d) Get the values used for the release

# ============================================================
# Q13 (5 min) — Kustomize
# ============================================================
# Given the base files in exercises/10-kustomize/kustomize-demo/base:
#   a) Preview what the dev overlay generates: kubectl kustomize ...
#   b) Apply the dev overlay to namespace exam2
#   c) Verify resources are created with "dev-" prefix

# ============================================================
# Q14 (4 min) — Node Affinity
# ============================================================
# Create a pod named "zone-pod" that:
#   - Uses nginx:alpine
#   - Has PREFERRED node affinity for nodes with label "zone=eu-west"
#   - Weight: 50
#   - Should still schedule even if no node has that label

# ============================================================
# Q15 (5 min) — Debugging
# ============================================================
# Apply broken-exam2.yaml (below). Three pods will be created.
# Each has a different problem. Find and fix ALL three:
#   - broken-1: Wrong image name
#   - broken-2: Label selector mismatch
#   - broken-3: Resource request exceeds cluster capacity
