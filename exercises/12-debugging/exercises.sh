# CKAD Practice - Debugging
# kubectl debug, troubleshooting pods, ephemeral containers

# ============================================================
# Exercise 1: Debug a CrashLoopBackOff pod
# ============================================================
# Task: Apply broken-crash.yaml. The pod will CrashLoopBackOff.
# Find the cause and fix it.
#
# Debugging steps:
#   kubectl get pods -n ckad                  # see CrashLoopBackOff status
#   kubectl describe pod crash-pod -n ckad    # check Events section
#   kubectl logs crash-pod -n ckad            # check application logs
#   kubectl logs crash-pod -n ckad --previous # logs from last crash
#
# Solution: The command has a typo — "slep" instead of "sleep"

# ============================================================
# Exercise 2: Debug an ImagePullBackOff pod
# ============================================================
# Task: Apply broken-image.yaml. The pod won't start.
# Find the cause and fix it.
#
# Debugging steps:
#   kubectl get pods -n ckad
#   kubectl describe pod image-pod -n ckad    # look at Events!
#
# Solution: The image name "ngnx:latest" is wrong — should be "nginx:latest"

# ============================================================
# Exercise 3: Debug a Pending pod
# ============================================================
# Task: Apply broken-pending.yaml. The pod stays Pending.
# Find the cause and fix it.
#
# Debugging steps:
#   kubectl get pods -n ckad
#   kubectl describe pod pending-pod -n ckad  # check Events + Conditions
#
# Common causes of Pending:
#   - Insufficient resources (CPU/memory)
#   - nodeSelector doesn't match any node
#   - PVC not bound
#   - Taint with no toleration
#
# Solution: The pod requests 64Gi of memory — way more than the node has

# ============================================================
# Exercise 4: kubectl debug (ephemeral containers)
# ============================================================
# Task: Use kubectl debug to troubleshoot a running pod.
#
# First, create a minimal pod (distroless — no shell inside):
#   kubectl run minimal --image=nginx:alpine -n ckad
#
# Now debug it by attaching an ephemeral container:
#   kubectl debug -it minimal -n ckad --image=busybox:1.36 --target=minimal
#
# Inside the debug container:
#   - You can see the processes of the target container
#   - Run: ps aux
#   - Run: wget -qO- localhost:80
#   - Run: cat /etc/resolv.conf
#   - Exit: exit
#
# This is how you debug containers that don't have a shell.

# ============================================================
# Exercise 5: kubectl debug — copy and modify
# ============================================================
# Task: Create a copy of a pod with a different command for debugging.
#
# kubectl debug minimal -n ckad --copy-to=debug-copy --container=minimal -- sh
#
# This creates a new pod "debug-copy" as a copy of "minimal" but
# overrides the command to "sh" so you get a shell.
#
# Useful when you need to debug a pod without affecting the running one.

# ============================================================
# Exercise 6: Debug node issues
# ============================================================
# Task: Use kubectl debug to start a debugging pod on a specific node.
#
# kubectl debug node/$(kubectl get nodes -o jsonpath='{.items[0].metadata.name}') -it --image=busybox:1.36
#
# This gives you a shell with access to the host filesystem at /host
# You can check:
#   ls /host/var/log/
#   cat /host/etc/os-release
#   df -h

# ============================================================
# Exercise 7: Systematic debugging workflow
# ============================================================
# MEMORISE this workflow for the exam:
#
# Pod not starting?
# 1. kubectl get pods                → check STATUS
# 2. kubectl describe pod <name>     → check Events (bottom)
# 3. kubectl logs <name>             → check app logs
# 4. kubectl logs <name> --previous  → check previous crash logs
#
# STATUS meanings:
#   Pending         → scheduling issue (resources, taints, nodeSelector, PVC)
#   ImagePullBackOff → wrong image name, no access to registry
#   CrashLoopBackOff → container starts then crashes (check logs)
#   CreateContainerConfigError → bad ConfigMap/Secret reference
#   Init:0/1        → init container hasn't completed
#   ErrImagePull    → first attempt to pull failed
#
# Service not working?
# 1. kubectl get endpoints <service>  → does it have pod IPs?
# 2. kubectl get pods --show-labels   → do labels match the service selector?
# 3. kubectl run tmp --image=busybox -it --rm -- wget -qO- <service-name>:<port>
