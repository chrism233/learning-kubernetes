# CKAD Practice - Multi-Container Pod Patterns
# Sidecar, Ambassador, Adapter, Init Containers

# ============================================================
# Exercise 1: Sidecar - Log Shipping
# ============================================================
# Task: Create a pod named "sidecar-logging" with:
#   Container 1 (app): nginx:alpine — the main application
#   Container 2 (sidecar): busybox:1.36 — ships logs
#     command: ['sh', '-c', 'tail -f /var/log/nginx/access.log']
#   Both share an emptyDir volume mounted at /var/log/nginx
#
# The sidecar pattern: a helper container that enhances the main container
# without modifying it. Common use: log collection, monitoring agents.
#
# Solution: see solutions/sidecar-logging.yaml

# ============================================================
# Exercise 2: Sidecar - Content Sync
# ============================================================
# Task: Create a pod named "content-sync" with:
#   Container 1 (web): nginx:alpine
#     Mounts volume at /usr/share/nginx/html
#   Container 2 (sync): busybox:1.36
#     command: ['sh', '-c', 'while true; do echo "<h1>Updated: $(date)</h1>" > /content/index.html; sleep 10; done']
#     Mounts same volume at /content
#
# The sync container keeps updating content that nginx serves.
# Port-forward and refresh to see it change:
#   kubectl port-forward pod/content-sync 8080:80 -n ckad
#
# Solution: see solutions/sidecar-content.yaml

# ============================================================
# Exercise 3: Init Container - Wait for Service
# ============================================================
# Task: Create a pod named "init-wait" with:
#   Init container: busybox:1.36
#     command: ['sh', '-c', 'until nslookup mydb.ckad.svc.cluster.local; do echo waiting for mydb; sleep 2; done']
#   Main container: nginx:alpine
#
# The init container blocks until a service named "mydb" exists.
# 
# Step 1: Apply the pod — it will stay in "Init:0/1" state
# Step 2: Create the mydb service:
#   kubectl run mydb --image=redis:alpine --port=6379 -n ckad
#   kubectl expose pod mydb --port=6379 --name=mydb -n ckad
# Step 3: Watch the pod transition from Init to Running
#
# Solution: see solutions/init-wait.yaml

# ============================================================
# Exercise 4: Init Container - Setup
# ============================================================
# Task: Create a pod named "init-setup" with:
#   Init container 1: name=download, image=busybox:1.36
#     command: ['sh', '-c', 'echo "config loaded" > /config/app.conf']
#   Init container 2: name=permissions, image=busybox:1.36
#     command: ['sh', '-c', 'chmod 644 /config/app.conf']
#   Main container: nginx:alpine, volume at /etc/app
#
# Init containers run in ORDER, one at a time, before the main container starts.
#
# Solution: see solutions/init-setup.yaml

# ============================================================
# Exercise 5: Ambassador Pattern
# ============================================================
# Task: Create a pod named "ambassador-pod" simulating the ambassador pattern:
#   Container 1 (app): nginx:alpine — the main app
#   Container 2 (ambassador): busybox:1.36
#     command: ['sh', '-c', 'echo "Ambassador proxying to external DB"; sleep 3600']
#
# Ambassador pattern: a proxy container that handles external connections
# on behalf of the main container. The app talks to localhost;
# the ambassador handles routing to the actual external service.
#
# In real life: envoy proxy, haproxy, or a custom proxy as ambassador.
#
# Solution: see solutions/ambassador-pod.yaml

# ============================================================
# Exercise 6: Adapter Pattern
# ============================================================
# Task: Create a pod named "adapter-pod" simulating the adapter pattern:
#   Container 1 (app): nginx:alpine — generates logs in nginx format
#   Container 2 (adapter): busybox:1.36
#     command: ['sh', '-c', 'tail -f /var/log/nginx/access.log | sed "s/^/[FORMATTED] /" > /output/formatted.log']
#     Reads logs, transforms them, writes formatted output
#   Shared volumes: /var/log/nginx and /output
#
# Adapter pattern: transforms output from the main container into a
# standardised format. Common use: log format normalisation.
#
# Solution: see solutions/adapter-pod.yaml

# ============================================================
# Exercise 7: Multi-Container Debugging
# ============================================================
# Task: Given a multi-container pod, practice these commands:
#
# View logs from a specific container:
#   kubectl logs <pod> -c <container-name> -n ckad
#
# Exec into a specific container:
#   kubectl exec <pod> -c <container-name> -n ckad -- sh
#
# Describe and check individual container status:
#   kubectl describe pod <pod> -n ckad
#   (look at the "Containers:" section — each has its own State)
#
# If you don't specify -c, kubectl picks the first container.
