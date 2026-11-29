# StartTech Application (`starttech-application`)

Full-stack React + Golang (MuchTodo) application with Kubernetes deployment manifests and automated GitHub Actions CI/CD pipelines for Amazon EKS, S3, and CloudFront.

## Repository Structure

- `frontend/`: React + Vite SPA configured to call `/api` via relative paths for unified CloudFront HTTPS routing.
- `backend/`: Golang REST API (`cmd/api/main.go`) with multi-stage `Dockerfile`, structured JSON logging to `stdout`, `/api/v1/health` & `/health` endpoints, and `REDIS_HOST` / `MONGO_URI` environment variable support.
- `k8s/`: Kubernetes manifests (`deployment.yaml`, `service.yaml`, `ingress.yaml`) with zero-downtime `RollingUpdate` strategy (`maxSurge: 1`, `maxUnavailable: 0`).
- `.github/workflows/`: Automated `frontend-ci-cd.yml` and `backend-ci-cd.yml` pipelines.
- `scripts/`: Helper scripts for manual deployment, health checks, and rollbacks.

## Required GitHub Secrets

- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `AWS_REGION` (`eu-west-2`)
- `S3_BUCKET_NAME`
- `CLOUDFRONT_DISTRIBUTION_ID`
