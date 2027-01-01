# Jenkins CI/CD to Kubernetes

> **Portfolio / demo project** — example pipeline for learning and portfolio purposes. No production metrics are claimed.

A Jenkins declarative pipeline that builds a Docker image, pushes it to a container registry and deploys it to Kubernetes (GKE/AKS or any cluster) with `kubectl`.

## Pipeline stages

1. **Checkout** — pull source from SCM.
2. **Build image** — `docker build` tagged with the Jenkins build number.
3. **Push image** — log in to the registry using Jenkins credentials (never hard-coded) and push.
4. **Deploy** — `kubectl apply` the manifests in `k8s/`, then `kubectl set image` to the new tag.
5. **Verify** — `kubectl rollout status` waits for the deployment to become ready.

## Files

| File | Purpose |
| --- | --- |
| `Jenkinsfile` | Declarative pipeline definition |
| `k8s/deployment.yaml` | Deployment (2 replicas, probes, resource limits) and Service |
| `Dockerfile` | Sample application image |

## Prerequisites

- Jenkins agent with Docker and `kubectl` installed
- Jenkins credentials: `registry-credentials` (username/password) and a kubeconfig credential/file for the target cluster
- A container registry you can push to (set `REGISTRY`/`IMAGE` in the Jenkinsfile)

## Rollback

```bash
kubectl rollout history deployment/demo-app
kubectl rollout undo deployment/demo-app
kubectl rollout status deployment/demo-app
```

Pin images by immutable tag/digest so a rollback returns to a known image.

## Author

Tanvi Mathkar — DevOps & Cloud Engineer · [LinkedIn](https://www.linkedin.com/in/tanvimathkar/) · [GitHub](https://github.com/TanviMathkar)
