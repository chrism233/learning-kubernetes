# CKAD Practice - Deployments, Jobs, CronJobs
# Rolling updates, Rollbacks, Jobs, CronJobs

# ============================================================
# Exercise 1: Rolling Update
# ============================================================
# Task:
#   a) Create a deployment "web" with 4 replicas using nginx:1.26-alpine
#   b) Update the image to nginx:1.27-alpine
#   c) Watch the rollout happening
#   d) Check the rollout history
#
# Solution:
# kubectl create deployment web --image=nginx:1.26-alpine --replicas=4 -n ckad
# kubectl set image deployment/web nginx=nginx:1.27-alpine -n ckad
# kubectl rollout status deployment/web -n ckad
# kubectl rollout history deployment/web -n ckad

# ============================================================
# Exercise 2: Rollback
# ============================================================
# Task:
#   a) Update the "web" deployment to a BAD image: nginx:9.9.9 (doesn't exist)
#   b) Check the rollout status (it will be stuck)
#   c) Rollback to the previous version
#   d) Verify pods are running again
#
# Solution:
# kubectl set image deployment/web nginx=nginx:9.9.9 -n ckad
# kubectl rollout status deployment/web -n ckad          # will show stuck
# kubectl rollout undo deployment/web -n ckad            # rollback!
# kubectl get pods -n ckad                               # verify

# ============================================================
# Exercise 3: Rollback to specific revision
# ============================================================
# Task: Rollback the "web" deployment to revision 1 (the original nginx:1.26)
#
# Solution:
# kubectl rollout history deployment/web -n ckad         # see revisions
# kubectl rollout undo deployment/web --to-revision=1 -n ckad

# ============================================================
# Exercise 4: Deployment Strategy
# ============================================================
# Task: Create a deployment YAML with a RollingUpdate strategy:
#   - maxSurge: 1
#   - maxUnavailable: 0  (zero downtime)
#
# Solution: see rolling-deployment-solution.yaml

# ============================================================
# Exercise 5: Job
# ============================================================
# Task: Create a Job named "math-job" that:
#   - Runs busybox
#   - Executes: echo "3 + 5 = 8"
#   - Completes 3 times (completions: 3)
#   - Runs 2 at a time (parallelism: 2)
#   - Has a backoff limit of 4
#
# Solution:
# kubectl create job math-job --image=busybox --dry-run=client -o yaml -n ckad > job.yaml
# Then edit to add completions, parallelism, backoffLimit
# See job-solution.yaml

# ============================================================
# Exercise 6: CronJob
# ============================================================
# Task: Create a CronJob named "backup-job" that:
#   - Runs every 5 minutes
#   - Uses busybox image
#   - Runs command: echo "Backup completed at $(date)"
#   - Keeps 3 successful history and 1 failed history
#
# Solution:
# kubectl create cronjob backup-job --image=busybox --schedule="*/5 * * * *" --dry-run=client -o yaml -n ckad > cronjob.yaml
# See cronjob-solution.yaml

# ============================================================
# Exercise 7: Canary Deployment
# ============================================================
# Task: Simulate a canary deployment:
#   a) Create deployment "app-v1" with 4 replicas, image nginx:1.26, label version=v1
#   b) Create deployment "app-v2" with 1 replica, image nginx:1.27, label version=v2
#   c) Both should have label "app=myapp"
#   d) Create a single service "myapp" that selects "app=myapp"
#   Result: ~80% traffic goes to v1, ~20% to v2
#
# Solution:
# kubectl create deployment app-v1 --image=nginx:1.26-alpine --replicas=4 -n ckad
# kubectl label deployment app-v1 version=v1 -n ckad
# kubectl create deployment app-v2 --image=nginx:1.27-alpine --replicas=1 -n ckad
# kubectl label deployment app-v2 version=v2 -n ckad
# kubectl expose deployment app-v1 --name=myapp --port=80 --selector=app=myapp -n ckad
