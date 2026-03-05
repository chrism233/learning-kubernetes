# CKAD Practice - Observability
# Probes, Logging, Debugging

# ============================================================
# Exercise 1: Liveness Probe (HTTP)
# ============================================================
# Task: Create a pod named "liveness-pod" with an HTTP liveness probe that:
#   - Checks path "/" on port 80
#   - Initial delay: 5 seconds
#   - Period: 10 seconds
#   - Failure threshold: 3
#
# Solution: see liveness-pod-solution.yaml

# ============================================================
# Exercise 2: Readiness Probe
# ============================================================
# Task: Create a pod named "readiness-pod" with:
#   - A readiness probe checking TCP port 80
#   - Initial delay: 2 seconds
#   - Period: 5 seconds
#
# Why it matters: A pod without a readiness probe receives traffic immediately,
# even if the app isn't ready. This causes errors for users.
#
# Solution: see readiness-pod-solution.yaml

# ============================================================
# Exercise 3: Startup Probe
# ============================================================
# Task: Create a pod named "slow-start-pod" with:
#   - A startup probe (HTTP GET on / port 80)
#   - Failure threshold: 30
#   - Period: 10 seconds
#   (This gives the app up to 5 minutes to start)
#
# Why: Startup probes protect slow-starting containers.
#      Without one, the liveness probe would kill the container before it starts.
#
# Solution: see startup-pod-solution.yaml

# ============================================================
# Exercise 4: Viewing Logs
# ============================================================
# Task: Practice these logging commands:
#
# kubectl logs <pod-name>                    # current logs
# kubectl logs <pod-name> --previous         # logs from crashed container
# kubectl logs <pod-name> -f                 # follow/stream logs
# kubectl logs <pod-name> --tail=20          # last 20 lines
# kubectl logs <pod-name> -c <container>     # specific container in multi-container pod
# kubectl logs -l app=webapp                 # all pods matching a label

# ============================================================
# Exercise 5: Debugging a broken pod
# ============================================================
# Task: Apply the broken-pod.yaml file. Figure out why it's failing and fix it.
#
# Debugging workflow:
# 1. kubectl get pods -n ckad           (check STATUS)
# 2. kubectl describe pod <name> -n ckad (check Events at the bottom)
# 3. kubectl logs <name> -n ckad        (check app logs)
# 4. Fix the issue and re-apply
#
# Solution: The image name is wrong — "ngiinx" instead of "nginx"

# ============================================================
# Exercise 6: kubectl top (metrics)
# ============================================================
# Task: View CPU and memory usage of pods and nodes
#
# kubectl top nodes
# kubectl top pods -n ckad
# kubectl top pods --sort-by=memory -n ckad
#
# Note: Requires metrics-server (already installed in Rancher Desktop/k3s)

# ============================================================
# Exercise 7: Init Containers
# ============================================================
# Task: Create a pod with an init container that:
#   - Runs busybox
#   - Writes "App initialized" to /work-dir/init.txt
#   - The main nginx container mounts the same volume and can read the file
#
# This tests multi-container coordination.
# Solution: see init-container-solution.yaml
