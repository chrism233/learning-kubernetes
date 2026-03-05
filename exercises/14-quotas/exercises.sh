# CKAD Practice - Resource Quotas & LimitRanges
# Namespace-level resource controls

# ============================================================
# Exercise 1: ResourceQuota
# ============================================================
# Task: Create a ResourceQuota named "ns-quota" in namespace "ckad" that:
#   - Limits total CPU requests to 2 cores
#   - Limits total memory requests to 2Gi
#   - Limits total CPU limits to 4 cores
#   - Limits total memory limits to 4Gi
#   - Limits max 10 pods
#
# Solution: see solutions/resource-quota.yaml
#
# After applying, check: kubectl describe quota ns-quota -n ckad
# Then try creating pods — once quota is active, ALL pods must
# specify resource requests/limits or they'll be rejected.

# ============================================================
# Exercise 2: LimitRange
# ============================================================
# Task: Create a LimitRange named "default-limits" in namespace "ckad" that:
#   - Sets default CPU request: 100m, default CPU limit: 200m
#   - Sets default memory request: 64Mi, default memory limit: 128Mi
#   - Sets max CPU: 1 core, max memory: 1Gi
#   - Sets min CPU: 50m, min memory: 32Mi
#
# LimitRange = defaults and limits for INDIVIDUAL containers.
# ResourceQuota = limits for the ENTIRE namespace.
#
# Solution: see solutions/limit-range.yaml

# ============================================================
# Exercise 3: Test Quota Enforcement
# ============================================================
# Task: With the quota active, try to create a pod WITHOUT resource specs.
#
# kubectl run test-pod --image=nginx:alpine -n ckad
#
# What happens?
#   - If LimitRange exists → pod gets default resources, creation succeeds
#   - If NO LimitRange → pod rejected because quota requires resources
#
# This is why LimitRange and ResourceQuota are often used together.

# ============================================================
# Exercise 4: Exceed the Quota
# ============================================================
# Task: Try to exceed the quota by creating too many pods or
#        requesting too many resources.
#
# kubectl create deployment quota-test --image=nginx:alpine --replicas=20 -n ckad
#
# Check: kubectl get deployment quota-test -n ckad
#        kubectl describe deployment quota-test -n ckad
#        kubectl get events -n ckad --sort-by='.lastTimestamp'
#
# The deployment will create pods until the quota is exhausted,
# then new pods will fail with "exceeded quota" errors.

# ============================================================
# Exercise 5: View Quota Usage
# ============================================================
# Task: Check current quota usage vs limits.
#
# kubectl describe quota -n ckad
# kubectl get resourcequota -n ckad -o yaml
#
# The output shows Used vs Hard limits for each resource.

# ============================================================
# Key Concepts:
# ============================================================
# ResourceQuota     → namespace-level total limits
# LimitRange        → per-container defaults and min/max
# requests          → guaranteed resources (scheduler uses this)
# limits            → maximum resources (container gets killed/throttled if exceeded)
#
# CPU throttled if exceeds limit (doesn't get killed)
# Memory → OOMKilled if exceeds limit
