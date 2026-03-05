# CKAD Practice - Container Images & Dockerfiles
# Build, tag, push, and understand container images

# ============================================================
# Exercise 1: Understand a Dockerfile
# ============================================================
# Task: Read the Dockerfile below and answer:
#   a) What base image does it use?
#   b) What port does the app listen on?
#   c) What user does it run as?
#   d) What's the difference between COPY and ADD?
#
# See: sample-app/Dockerfile
#
# Answers:
#   a) node:20-alpine
#   b) 3000
#   c) node (non-root, UID 1000)
#   d) COPY just copies files. ADD can also extract tarballs and fetch URLs.
#      Best practice: always use COPY unless you need ADD's extra features.

# ============================================================
# Exercise 2: Build an image
# ============================================================
# Task: Build the sample-app Dockerfile and tag it.
#
# Using nerdctl (Rancher Desktop):
#   nerdctl build -t my-app:v1 exercises/13-dockerfiles/sample-app/
#
# Or using docker:
#   docker build -t my-app:v1 exercises/13-dockerfiles/sample-app/
#
# Verify:
#   nerdctl images | grep my-app

# ============================================================
# Exercise 3: Multi-stage build
# ============================================================
# Task: Read the multi-stage Dockerfile and understand why it's better.
#
# See: multi-stage/Dockerfile
#
# Key concept: Multi-stage builds use multiple FROM statements.
# The first stage builds the app, the second copies only the output.
# Result: much smaller final image (no build tools, no source code).

# ============================================================
# Exercise 4: Run your built image in Kubernetes
# ============================================================
# Task: Deploy the image you built in Exercise 2 to your cluster.
#
# kubectl run my-app --image=my-app:v1 --port=3000 -n ckad
#
# IMPORTANT: If using Rancher Desktop with containerd, images built with
# nerdctl are automatically available to the cluster.
# If using dockerd, same with docker build.
#
# Check:
#   kubectl get pods -n ckad
#   kubectl port-forward pod/my-app 3000:3000 -n ckad
#   # Open http://localhost:3000

# ============================================================
# Exercise 5: Modify and rebuild
# ============================================================
# Task: 
#   a) Change the app response in sample-app/server.js
#   b) Rebuild with tag v2: nerdctl build -t my-app:v2 .
#   c) Update the running pod: kubectl set image pod/my-app my-app=my-app:v2 -n ckad
#
# Or delete and recreate:
#   kubectl delete pod my-app -n ckad
#   kubectl run my-app --image=my-app:v2 --port=3000 -n ckad

# ============================================================
# Exercise 6: Image security best practices
# ============================================================
# Know these for the exam:
#
# 1. Use specific tags, not :latest
#    BAD:  image: nginx:latest
#    GOOD: image: nginx:1.27-alpine
#
# 2. Use non-root users
#    USER node     (in Dockerfile)
#    runAsNonRoot: true  (in pod securityContext)
#
# 3. Use minimal base images
#    alpine, distroless, scratch
#
# 4. Use .dockerignore to exclude unnecessary files
#    node_modules, .git, *.md, etc.
#
# 5. Use multi-stage builds to reduce image size

# ============================================================
# Key Commands:
# ============================================================
# nerdctl build -t <name>:<tag> <path>    Build an image
# nerdctl images                          List images
# nerdctl tag <image> <new-name>:<tag>    Tag an image
# nerdctl push <image>                    Push to registry
# nerdctl inspect <image>                 Image details
