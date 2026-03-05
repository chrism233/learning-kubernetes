# CKAD Practice - Core Concepts
# Work through these exercises in order. Try to solve each one before looking at the solution.

# ============================================================
# Exercise 1: Pods
# ============================================================
# Task: Create a pod named "webapp" using the nginx:1.27-alpine image in the "ckad" namespace.
# The pod should have a label "app=webapp" and expose port 80.
# 
# Hint: Use imperative commands! Don't write YAML from scratch.
#
# Solution (try first before looking!):
# kubectl create namespace ckad
# kubectl run webapp --image=nginx:1.27-alpine --port=80 -l app=webapp -n ckad

# ============================================================
# Exercise 2: Generate YAML without creating
# ============================================================
# Task: Generate the YAML for a pod named "redis-pod" using redis:7-alpine
#        but DON'T create it — just output the YAML. Then save it to a file.
#
# This is a CRITICAL exam skill — generate YAML, then edit it.
#
# Solution:
# kubectl run redis-pod --image=redis:7-alpine --dry-run=client -o yaml > redis-pod.yaml

# ============================================================
# Exercise 3: Deployments
# ============================================================
# Task: Create a deployment named "api-server" with 3 replicas using nginx:1.27-alpine
#        in the ckad namespace, exposing port 8080.
#
# Solution:
# kubectl create deployment api-server --image=nginx:1.27-alpine --replicas=3 --port=8080 -n ckad

# ============================================================
# Exercise 4: Services
# ============================================================
# Task: Expose the "api-server" deployment from Exercise 3 as a ClusterIP service
#        on port 80 targeting container port 8080.
#
# Solution:
# kubectl expose deployment api-server --port=80 --target-port=8080 -n ckad

# ============================================================
# Exercise 5: Labels and Selectors
# ============================================================
# Task: 
#   a) Add a label "tier=frontend" to the webapp pod
#   b) List all pods with the label "app=webapp"
#   c) List all pods with label "tier" set to anything
#
# Solution:
# kubectl label pod webapp tier=frontend -n ckad
# kubectl get pods -l app=webapp -n ckad
# kubectl get pods -l tier -n ckad

# ============================================================
# Exercise 6: Edit a running resource
# ============================================================
# Task: Change the image of the api-server deployment to nginx:latest
#        using TWO different methods.
#
# Solution (Method 1 - set image):
# kubectl set image deployment/api-server nginx=nginx:latest -n ckad
#
# Solution (Method 2 - edit):
# kubectl edit deployment api-server -n ckad
# (change the image in the editor, save and quit)

# ============================================================
# Exercise 7: Cleanup
# ============================================================
# Task: Delete all resources in the ckad namespace, then delete the namespace.
#
# Solution:
# kubectl delete all --all -n ckad
# kubectl delete namespace ckad
