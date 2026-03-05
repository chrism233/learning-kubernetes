# CKAD Study Plan

## Exam Overview
- **Duration:** 2 hours
- **Format:** Performance-based (hands-on tasks in a live cluster)
- **Passing score:** 66%
- **Open book:** You CAN use kubernetes.io/docs during the exam
- **Environment:** Linux terminal with kubectl, vim/nano

## Exam Domains & Weights (2025 Curriculum)

### 1. Application Design and Build — 20%
- [ ] Define, build, and modify container images
- [ ] Choose and use the right workload resource (Deployment, DaemonSet, CronJob, etc.)
- [ ] Understand multi-container Pod design patterns (sidecar, init containers)
- [ ] Utilize persistent and ephemeral volumes

### 2. Application Deployment — 20%
- [ ] Use Kubernetes primitives to implement common deployment strategies (rolling, blue/green, canary)
- [ ] Understand Deployments and how to perform rolling updates/rollbacks
- [ ] Use the Helm package manager to deploy existing packages
- [ ] Kustomize

### 3. Application Observability and Maintenance — 15%
- [ ] Understand API deprecations
- [ ] Implement probes and health checks (liveness, readiness, startup)
- [ ] Use built-in CLI tools to monitor Kubernetes applications
- [ ] Utilize container logs
- [ ] Debugging in Kubernetes

### 4. Application Environment, Configuration, and Security — 25%
- [ ] Discover and use resources that extend Kubernetes (CRD, Operators)
- [ ] Understand authentication, authorization, and admission control
- [ ] Use ConfigMaps and Secrets to configure applications
- [ ] Understand ServiceAccounts
- [ ] Understand SecurityContexts
- [ ] Understand ResourceRequirements (requests/limits)

### 5. Services and Networking — 20%
- [ ] Demonstrate basic understanding of NetworkPolicies
- [ ] Provide and troubleshoot access to applications via Services
- [ ] Use Ingress rules to expose applications

## Recommended Study Timeline (4-6 weeks)

### Week 1-2: Core Concepts
- Pods, ReplicaSets, Deployments
- Services (ClusterIP, NodePort, LoadBalancer)
- Namespaces, Labels, Selectors
- **Practice:** exercises/01-core-concepts/

### Week 2-3: Configuration
- ConfigMaps, Secrets
- SecurityContexts
- Resource Requests/Limits
- ServiceAccounts
- **Practice:** exercises/02-configuration/

### Week 3-4: Multi-Container Pods & Observability
- Init containers, Sidecars
- Probes (liveness, readiness, startup)
- Logging, Debugging
- **Practice:** exercises/03-observability/

### Week 4-5: Deployments & Networking
- Rolling updates, Rollbacks
- Jobs, CronJobs
- NetworkPolicies
- Ingress
- Helm basics
- **Practice:** exercises/04-deployments/
- **Practice:** exercises/05-networking/

### Week 5-6: Mock Exams & Speed Drills
- Timed practice sessions
- Imperative commands (SPEED IS KEY)
- Practice with exam-like scenarios
- **Practice:** exercises/06-mock-exam/

## Key Resources
- https://kubernetes.io/docs/ (allowed during exam — learn to navigate it fast!)
- https://github.com/dgkanatsios/CKAD-exercises (community practice questions)
- https://killer.sh (free practice exam included with exam purchase)

## Critical Exam Skills
1. **Speed with imperative commands** — don't write YAML from scratch when kubectl can generate it
2. **vim proficiency** — you'll edit YAML in a terminal
3. **kubectl explain** — built-in documentation (e.g., `kubectl explain pod.spec.containers`)
4. **Bookmarks** — bookmark key docs pages before the exam
