# CKAD Practice - Helm
# Install, upgrade, rollback, values, and chart management

# ============================================================
# Exercise 1: Verify Helm is installed
# ============================================================
# Task: Check Helm version and confirm it's working.
#
# Solution:
# helm version
# helm env

# ============================================================
# Exercise 2: Add a chart repository
# ============================================================
# Task: Add the Bitnami chart repository and update it.
#
# Solution:
# helm repo add bitnami https://charts.bitnami.com/bitnami
# helm repo update
# helm repo list

# ============================================================
# Exercise 3: Search for charts
# ============================================================
# Task: Search for nginx charts in the Bitnami repo.
#
# Solution:
# helm search repo nginx
# helm search repo bitnami/nginx --versions    # see all versions

# ============================================================
# Exercise 4: Install a chart
# ============================================================
# Task: Install the bitnami/nginx chart with:
#   - Release name: my-nginx
#   - Namespace: helm-test (create it if needed)
#   - Set replicaCount=2
#
# Solution:
# kubectl create namespace helm-test
# helm install my-nginx bitnami/nginx --namespace helm-test --set replicaCount=2
#
# Verify:
# helm list -n helm-test
# kubectl get all -n helm-test

# ============================================================
# Exercise 5: View chart values
# ============================================================
# Task: View all configurable values for the bitnami/nginx chart.
# Then view only the values you've overridden in your release.
#
# Solution:
# helm show values bitnami/nginx | head -50   # all defaults
# helm get values my-nginx -n helm-test         # your overrides

# ============================================================
# Exercise 6: Upgrade a release
# ============================================================
# Task: Upgrade my-nginx to use 3 replicas and set a custom service type.
#
# Solution:
# helm upgrade my-nginx bitnami/nginx --namespace helm-test \
#   --set replicaCount=3 \
#   --set service.type=ClusterIP
#
# Verify:
# helm list -n helm-test    # revision should increment
# kubectl get pods -n helm-test

# ============================================================
# Exercise 7: Rollback
# ============================================================
# Task: 
#   a) View the release history
#   b) Rollback to revision 1
#   c) Verify the rollback
#
# Solution:
# helm history my-nginx -n helm-test
# helm rollback my-nginx 1 -n helm-test
# helm history my-nginx -n helm-test    # new revision created
# kubectl get pods -n helm-test          # back to 2 replicas

# ============================================================
# Exercise 8: Install with a values file
# ============================================================
# Task: Create a values.yaml file and install a chart using it.
#
# Create values.yaml:
#   replicaCount: 2
#   service:
#     type: ClusterIP
#     port: 8080
#
# Solution:
# helm install my-app bitnami/nginx -n helm-test -f values.yaml
#
# Exam tip: --set overrides values from -f file.
# Priority order: --set > -f values.yaml > chart defaults

# ============================================================
# Exercise 9: Uninstall
# ============================================================
# Task: Uninstall the my-nginx release and verify it's gone.
#
# Solution:
# helm uninstall my-nginx -n helm-test
# helm list -n helm-test           # should be empty
# kubectl get all -n helm-test     # resources should be gone

# ============================================================
# Exercise 10: Dry Run and Template
# ============================================================
# Task: Preview what a helm install would create WITHOUT actually installing.
#
# Solution (two ways):
# helm install preview bitnami/nginx -n helm-test --dry-run
# helm template preview bitnami/nginx -n helm-test
#
# --dry-run sends to the server for validation
# template renders locally (no server needed)
#
# Exam tip: Use --dry-run to check your values are correct before installing.

# ============================================================
# Key Helm Commands Summary:
# ============================================================
# helm repo add <name> <url>         Add a repo
# helm repo update                   Refresh repos
# helm search repo <keyword>         Find charts
# helm install <release> <chart>     Install
# helm upgrade <release> <chart>     Upgrade
# helm rollback <release> <rev>      Rollback
# helm uninstall <release>           Delete
# helm list                          List releases
# helm history <release>             Release history
# helm show values <chart>           Chart defaults
# helm get values <release>          Current values
# helm template <release> <chart>    Render locally
