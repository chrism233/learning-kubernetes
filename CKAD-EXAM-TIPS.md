# CKAD Exam Tips

## Before the Exam

### 1. Bookmark these pages (allowed in exam)
You can use kubernetes.io/docs. Bookmark these for quick access:
- https://kubernetes.io/docs/reference/kubectl/cheatsheet/
- https://kubernetes.io/docs/concepts/workloads/controllers/deployment/
- https://kubernetes.io/docs/concepts/services-networking/network-policies/
- https://kubernetes.io/docs/concepts/configuration/configmap/
- https://kubernetes.io/docs/concepts/configuration/secret/
- https://kubernetes.io/docs/tasks/configure-pod-container/security-context/
- https://kubernetes.io/docs/concepts/services-networking/ingress/
- https://kubernetes.io/docs/tasks/job/automated-tasks-with-cron-jobs/

### 2. Practice vim
The exam terminal uses vim or nano. Be comfortable with:
```
i          - enter insert mode
Esc        - exit insert mode  
:wq        - save and quit
:q!        - quit without saving
dd         - delete line
yy / p     - copy/paste line
/search    - search for text
:%s/old/new/g  - find and replace
:set number    - show line numbers
:set paste     - paste without auto-indent (IMPORTANT for YAML)
```

### 3. Practice in a terminal, not an IDE
The exam is a remote Linux terminal. No VS Code, no autocomplete, no syntax highlighting.
Practice doing everything from the command line.

## During the Exam

### 1. Set up aliases immediately
```bash
alias k=kubectl
export do="--dry-run=client -o yaml"
```

### 2. Set the right namespace
Each question specifies a namespace. Before each question:
```bash
kubectl config set-context --current --namespace=<namespace>
```
This prevents accidentally creating resources in the wrong namespace.

### 3. Time management
- 2 hours, ~15-20 questions
- Average ~6-8 minutes per question
- **Skip hard questions** — come back to them later
- Easy questions first to bank points

### 4. Use imperative commands + edit
Don't write YAML from scratch. Generate it:
```bash
kubectl run nginx --image=nginx --dry-run=client -o yaml > q1.yaml
vim q1.yaml   # add what you need
kubectl apply -f q1.yaml
```

### 5. Verify EVERY answer
After applying, always check:
```bash
kubectl get <resource>
kubectl describe <resource>
```
Don't lose points because of a typo.

### 6. Use kubectl explain
Forgot the YAML structure for a liveness probe?
```bash
kubectl explain pod.spec.containers.livenessProbe
kubectl explain pod.spec.containers.livenessProbe.httpGet
```
Faster than searching docs.

### 7. Copy from docs
For complex resources (NetworkPolicy, Ingress), go to kubernetes.io/docs,
find the example YAML, copy it, and modify it. Don't try to write from memory.

### 8. Name your files per question
```bash
vim q1.yaml
vim q2.yaml
```
So you can go back and fix if needed.

## Common Mistakes to Avoid

1. **Wrong namespace** — always check which namespace the question asks for
2. **Label mismatch** — selector labels MUST match pod template labels
3. **Forgetting restartPolicy** — Jobs need `restartPolicy: Never` or `OnFailure`
4. **Resource limit < request** — limits must be >= requests
5. **YAML indentation** — use `:set paste` in vim before pasting
6. **Not verifying** — always `kubectl get` after creating

## Passing Score
- **66%** to pass
- You don't need to get everything right
- Focus on getting confident topics 100% correct first
