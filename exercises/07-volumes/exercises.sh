# CKAD Practice - Volumes
# PersistentVolumes, PersistentVolumeClaims, emptyDir, hostPath

# ============================================================
# Exercise 1: emptyDir Volume
# ============================================================
# Task: Create a pod named "cache-pod" with:
#   - Container: redis:7-alpine
#   - An emptyDir volume named "cache-vol" mounted at /data
#
# emptyDir = temporary storage that lives as long as the pod.
# Use case: scratch space, caching, sharing data between containers.
#
# Solution: see solutions/emptydir-pod.yaml

# ============================================================
# Exercise 2: emptyDir shared between containers
# ============================================================
# Task: Create a pod named "shared-vol-pod" with TWO containers:
#   Container 1: name=writer, image=busybox:1.36
#     command: ['sh', '-c', 'while true; do date >> /shared/log.txt; sleep 5; done']
#   Container 2: name=reader, image=busybox:1.36
#     command: ['sh', '-c', 'tail -f /shared/log.txt']
#   Both mount the same emptyDir volume at /shared
#
# This is a common exam pattern — two containers sharing a volume.
#
# Solution: see solutions/shared-emptydir.yaml

# ============================================================
# Exercise 3: hostPath Volume
# ============================================================
# Task: Create a pod named "hostpath-pod" with:
#   - Container: nginx:alpine
#   - A hostPath volume mounting the host's /tmp/k8s-data to /data in the container
#   - hostPath type: DirectoryOrCreate
#
# hostPath = maps a directory from the host node's filesystem.
# Use case: accessing host files, node-level logging.
# WARNING: Not suitable for multi-node clusters.
#
# Solution: see solutions/hostpath-pod.yaml

# ============================================================
# Exercise 4: PersistentVolume (PV)
# ============================================================
# Task: Create a PersistentVolume named "my-pv" with:
#   - Capacity: 1Gi
#   - Access mode: ReadWriteOnce
#   - hostPath: /mnt/data
#   - Storage class: manual
#   - Reclaim policy: Retain
#
# PV = a piece of storage provisioned by an admin.
# Think of it as the "physical disk."
#
# Solution: see solutions/pv.yaml

# ============================================================
# Exercise 5: PersistentVolumeClaim (PVC)
# ============================================================
# Task: Create a PersistentVolumeClaim named "my-pvc" that:
#   - Requests 500Mi of storage
#   - Access mode: ReadWriteOnce
#   - Storage class: manual
#
# PVC = a request FOR storage. It binds to a matching PV.
# Think of it as "I need a disk this big."
#
# Then verify: kubectl get pv,pvc -n ckad
# The PV status should show "Bound"
#
# Solution: see solutions/pvc.yaml

# ============================================================
# Exercise 6: Pod using a PVC
# ============================================================
# Task: Create a pod named "pvc-pod" that:
#   - Uses nginx:alpine
#   - Mounts "my-pvc" at /usr/share/nginx/html
#
# Then exec into the pod and create a file:
#   kubectl exec pvc-pod -n ckad -- sh -c "echo 'Hello from PV!' > /usr/share/nginx/html/index.html"
#
# Delete and recreate the pod — the data should persist!
#
# Solution: see solutions/pvc-pod.yaml

# ============================================================
# Exercise 7: Understanding Access Modes
# ============================================================
# No YAML needed — just understand these:
#
# ReadWriteOnce (RWO)  — can be mounted read-write by ONE node
# ReadOnlyMany  (ROX)  — can be mounted read-only by MANY nodes
# ReadWriteMany (RWX)  — can be mounted read-write by MANY nodes
#
# Exam tip: If a PVC won't bind, check that access modes match the PV.
