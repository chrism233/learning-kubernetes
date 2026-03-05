# CKAD Practice - Kustomize
# Base/overlay pattern for managing environment-specific configs

# ============================================================
# What is Kustomize?
# ============================================================
# Kustomize lets you customise YAML without templates.
# You define a "base" and then "overlays" that patch it for different environments.
# Built into kubectl: kubectl apply -k <directory>
#
# Base        = the default config (e.g., 1 replica, no resource limits)
# Overlay     = environment-specific patches (e.g., prod = 5 replicas, limits set)

# ============================================================
# Exercise 1: Create a Kustomize base
# ============================================================
# Task: Set up the base directory structure:
#
# kustomize-demo/
#   base/
#     deployment.yaml
#     service.yaml
#     kustomization.yaml
#
# Create the files in exercises/10-kustomize/kustomize-demo/base/
# Then run: kubectl apply -k exercises/10-kustomize/kustomize-demo/base/ --dry-run=client -o yaml
#
# Solution: see kustomize-demo/base/

# ============================================================
# Exercise 2: Create a dev overlay
# ============================================================
# Task: Create a dev overlay that:
#   - Uses the base
#   - Sets replicas to 1
#   - Adds a label: env=dev
#   - Adds a namePrefix: dev-
#
# kustomize-demo/
#   overlays/
#     dev/
#       kustomization.yaml
#
# Apply with: kubectl apply -k kustomize-demo/overlays/dev/ --dry-run=client -o yaml
#
# Solution: see kustomize-demo/overlays/dev/

# ============================================================
# Exercise 3: Create a prod overlay
# ============================================================
# Task: Create a prod overlay that:
#   - Uses the base
#   - Sets replicas to 5
#   - Adds a label: env=prod
#   - Adds a namePrefix: prod-
#   - Patches to add resource limits (cpu: 500m, memory: 256Mi)
#
# Solution: see kustomize-demo/overlays/prod/

# ============================================================
# Exercise 4: Preview and compare
# ============================================================
# Task: Use kubectl kustomize to preview what each overlay generates
#        WITHOUT applying it.
#
# Solution:
# kubectl kustomize kustomize-demo/base/
# kubectl kustomize kustomize-demo/overlays/dev/
# kubectl kustomize kustomize-demo/overlays/prod/
#
# Compare the output — same base, different configuration.

# ============================================================
# Key Kustomize Commands:
# ============================================================
# kubectl apply -k <dir>          Apply a kustomization directory
# kubectl kustomize <dir>         Preview generated YAML (dry run)
# kubectl delete -k <dir>         Delete resources from a kustomization
#
# Exam tip: You don't need to know advanced Kustomize.
# Know how to: apply -k, read a kustomization.yaml, understand base/overlay.
