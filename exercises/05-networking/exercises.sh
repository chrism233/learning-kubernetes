# CKAD Practice - Services and Networking
# Services, NetworkPolicies, Ingress

# ============================================================
# Exercise 1: Service Types
# ============================================================
# Task: Create three different service types for the same deployment:
#
# a) ClusterIP (default - internal only):
# kubectl create deployment svc-test --image=nginx:alpine --replicas=2 -n ckad
# kubectl expose deployment svc-test --name=svc-clusterip --port=80 -n ckad
#
# b) NodePort (external access via node port):
# kubectl expose deployment svc-test --name=svc-nodeport --port=80 --type=NodePort -n ckad
#
# c) Check both:
# kubectl get svc -n ckad
#
# Understand the difference:
# - ClusterIP: only reachable from inside the cluster
# - NodePort: reachable from outside via <NodeIP>:<NodePort>

# ============================================================
# Exercise 2: DNS and Service Discovery
# ============================================================
# Task: Prove that services can be reached by name inside the cluster.
#
# kubectl run dns-test --image=busybox:1.36 -it --rm -n ckad -- nslookup svc-clusterip.ckad.svc.cluster.local
#
# The format is: <service-name>.<namespace>.svc.cluster.local
# Within the same namespace, just <service-name> works.

# ============================================================
# Exercise 3: NetworkPolicy - Deny All Ingress
# ============================================================
# Task: Create a NetworkPolicy that denies ALL incoming traffic to pods
#        with label "app=secure-app" in the ckad namespace.
#
# Solution: see netpol-deny-all-solution.yaml

# ============================================================
# Exercise 4: NetworkPolicy - Allow Specific
# ============================================================
# Task: Create a NetworkPolicy that:
#   - Applies to pods with label "app=db"
#   - Only allows incoming traffic from pods with label "app=api"
#   - Only on port 5432
#
# Solution: see netpol-allow-api-solution.yaml

# ============================================================
# Exercise 5: NetworkPolicy - Egress
# ============================================================
# Task: Create a NetworkPolicy that:
#   - Applies to pods with label "app=restricted"
#   - Only allows outgoing traffic to port 53 (DNS) and port 443 (HTTPS)
#
# Solution: see netpol-egress-solution.yaml

# ============================================================
# Exercise 6: Ingress
# ============================================================
# Task: Create an Ingress resource that:
#   - Routes "myapp.local/" to service "web-frontend" port 80
#   - Routes "myapp.local/api" to service "api-server" port 80
#
# Solution: see ingress-solution.yaml
#
# Note: k3s comes with Traefik as the ingress controller — already installed!

# ============================================================
# Exercise 7: Port Forwarding (useful for debugging)
# ============================================================
# Task: Forward local port 8080 to a pod's port 80
#
# kubectl port-forward pod/<pod-name> 8080:80 -n ckad
# Then open http://localhost:8080 in your browser
#
# You can also forward to a service:
# kubectl port-forward svc/svc-clusterip 8080:80 -n ckad
