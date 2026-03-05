# CKAD Practice - Pod Scheduling
# Node selectors, Node affinity, Tolerations, Taints

# ============================================================
# Exercise 1: nodeSelector
# ============================================================
# Task: Create a pod named "gpu-pod" that only schedules on nodes
#        with the label "gpu=true"
#
# First, label your node:
#   kubectl label node $(kubectl get nodes -o jsonpath='{.items[0].metadata.name}') gpu=true
#
# Then create the pod with a nodeSelector.
#
# Solution: see solutions/nodeselector-pod.yaml
#
# To verify: kubectl get pod gpu-pod -o wide -n ckad  (check NODE column)
# Cleanup: kubectl label node <node-name> gpu-

# ============================================================
# Exercise 2: Node Affinity - Required
# ============================================================
# Task: Create a pod named "affinity-required" that MUST run on a node
#        with label "disktype=ssd"
#
# This uses requiredDuringSchedulingIgnoredDuringExecution
# = "MUST match or pod won't schedule"
#
# First: kubectl label node $(kubectl get nodes -o jsonpath='{.items[0].metadata.name}') disktype=ssd
#
# Solution: see solutions/affinity-required.yaml

# ============================================================
# Exercise 3: Node Affinity - Preferred
# ============================================================
# Task: Create a pod named "affinity-preferred" that PREFERS nodes
#        with label "zone=london" but will run elsewhere if needed.
#
# This uses preferredDuringSchedulingIgnoredDuringExecution
# = "prefer this, but schedule anywhere if no match"
#
# Don't label any node — the pod should still schedule!
#
# Solution: see solutions/affinity-preferred.yaml

# ============================================================
# Exercise 4: Taints and Tolerations
# ============================================================
# Task:
#   a) Taint your node with: special=true:NoSchedule
#   b) Create a pod without a toleration — it should stay Pending
#   c) Create a pod WITH the matching toleration — it should run
#
# Solution:
# kubectl taint node $(kubectl get nodes -o jsonpath='{.items[0].metadata.name}') special=true:NoSchedule
# kubectl run no-toleration --image=nginx:alpine -n ckad    # will be Pending
# Apply solutions/toleration-pod.yaml                        # will run
#
# Cleanup (IMPORTANT — remove the taint!):
# kubectl taint node $(kubectl get nodes -o jsonpath='{.items[0].metadata.name}') special=true:NoSchedule-
#
# Note the minus sign at the end — that removes the taint.

# ============================================================
# Exercise 5: Taint Effects
# ============================================================
# Understand these three effects (no YAML needed):
#
# NoSchedule     — new pods won't schedule (existing pods stay)
# PreferNoSchedule — try to avoid, but schedule if necessary
# NoExecute      — evicts existing pods AND prevents new ones
#
# Exam tip: If a pod is stuck in Pending, check for taints:
#   kubectl describe node <node> | grep -i taint

# ============================================================
# Exercise 6: Pod Topology Spread Constraints
# ============================================================
# Task: Create a deployment named "spread-app" with 4 replicas that
#        tries to spread evenly across nodes.
#
# (On a single-node cluster this won't have visible effect,
#  but you need to know the YAML structure for the exam.)
#
# Solution: see solutions/topology-spread.yaml

# ============================================================
# Quick Reference:
# ============================================================
# nodeSelector:         Simple key-value label matching
# nodeAffinity:         Richer expressions (In, NotIn, Exists, etc.)
#   required...         MUST match
#   preferred...        PREFER but not required (has weight)
# tolerations:          Allow pod to schedule on tainted nodes
# taints:               Repel pods from nodes
#
# kubectl explain pod.spec.nodeSelector
# kubectl explain pod.spec.affinity.nodeAffinity
# kubectl explain pod.spec.tolerations
