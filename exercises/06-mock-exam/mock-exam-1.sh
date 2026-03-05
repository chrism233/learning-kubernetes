# CKAD Mock Exam - Timed Practice
# Set a timer for 2 hours and try to complete all tasks.
# You may use https://kubernetes.io/docs/ as reference (allowed in real exam).
# Target: complete in under 2 hours with 66%+ correct.

# ============================================================
# Question 1 (5 min) - Pod with specific requirements
# ============================================================
# Create a pod named "exam-pod" in namespace "exam" with:
#   - Image: nginx:1.27-alpine
#   - Label: tier=web
#   - Resource requests: cpu=100m, memory=64Mi
#   - Resource limits: cpu=200m, memory=128Mi
#   - Liveness probe: HTTP GET / on port 80, delay 10s, period 5s
#   - Environment variable: APP_ENV=production

# ============================================================
# Question 2 (5 min) - Multi-container Pod
# ============================================================
# Create a pod named "sidecar-pod" in namespace "exam" with TWO containers:
#   Container 1: name=app, image=nginx:alpine
#   Container 2: name=logger, image=busybox:1.36
#     command: ['sh', '-c', 'while true; do echo "$(date) - logging" >> /var/log/app.log; sleep 5; done']
#   Both containers should share a volume mounted at /var/log

# ============================================================
# Question 3 (3 min) - Deployment + Scale
# ============================================================
# a) Create a deployment "api" with image httpd:2.4-alpine and 2 replicas in "exam" namespace
# b) Scale it to 5 replicas
# c) Update the image to httpd:2.4
# d) Record the rollout history

# ============================================================  
# Question 4 (5 min) - ConfigMap + Secret
# ============================================================
# a) Create a ConfigMap "app-settings" with: CACHE_TTL=300, LOG_FORMAT=json
# b) Create a Secret "api-key" with: API_KEY=abc123secret
# c) Create a pod "config-test" that:
#    - Uses the ConfigMap as environment variables
#    - Mounts the Secret as a volume at /etc/secrets

# ============================================================
# Question 5 (5 min) - Job and CronJob
# ============================================================
# a) Create a Job "data-export" that:
#    - Runs: echo "Exporting data..."
#    - Uses busybox image
#    - Completes 5 times with parallelism of 2
#    - Has activeDeadlineSeconds of 60
#
# b) Create a CronJob "hourly-check" that runs every hour
#    and executes: curl -s http://api.exam.svc.cluster.local/health

# ============================================================
# Question 6 (7 min) - NetworkPolicy
# ============================================================
# Create a NetworkPolicy "api-netpol" in namespace "exam" that:
#   - Applies to pods with label "app=api"
#   - Allows ingress ONLY from pods with label "app=frontend" on port 80
#   - Allows egress ONLY to pods with label "app=database" on port 5432
#   - Allows egress to DNS (port 53 UDP/TCP)

# ============================================================
# Question 7 (5 min) - Service + Ingress  
# ============================================================
# a) Expose the "api" deployment as a ClusterIP service on port 80
# b) Create an Ingress that routes "exam.local/api" to this service

# ============================================================
# Question 8 (5 min) - SecurityContext + ServiceAccount
# ============================================================
# a) Create a ServiceAccount "restricted-sa" in namespace "exam"
# b) Create a pod "restricted-pod" that:
#    - Uses the "restricted-sa" ServiceAccount
#    - Runs as user 1000, group 2000
#    - Has readOnlyRootFilesystem: true
#    - Mounts an emptyDir at /tmp (since root fs is read-only)

# ============================================================
# Question 9 (3 min) - Debugging
# ============================================================
# A deployment named "broken-deploy" exists in namespace "exam".
# (Apply broken-deploy.yaml first)
# Find out why the pods are failing and fix the issue.

# ============================================================
# Question 10 (5 min) - Rollback
# ============================================================
# a) Check the rollout history of the "api" deployment
# b) Rollback to the first revision
# c) Verify the image is back to the original

# ============================================================
# SCORING:
# Each question = 10 points
# Passing = 66 points (7/10 questions fully correct)
# Time limit: 2 hours
# ============================================================
