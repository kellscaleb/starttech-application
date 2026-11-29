#!/bin/bash
set -e

AWS_REGION=${AWS_REGION:-eu-west-2}
ECR_REPO=${ECR_REPOSITORY:-starttech-backend-api}
CLUSTER_NAME=${EKS_CLUSTER_NAME:-starttech-cluster}
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
ECR_REGISTRY="${ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"
IMAGE_TAG=$(git rev-parse --short HEAD 2>/dev/null || echo "latest")

aws ecr get-login-password --region "$AWS_REGION" | docker login --username AWS --password-stdin "$ECR_REGISTRY"

cd "$(dirname "$0")/.."
docker build -t "${ECR_REGISTRY}/${ECR_REPO}:${IMAGE_TAG}" -t "${ECR_REGISTRY}/${ECR_REPO}:latest" ./backend
docker push "${ECR_REGISTRY}/${ECR_REPO}:${IMAGE_TAG}"
docker push "${ECR_REGISTRY}/${ECR_REPO}:latest"

aws eks update-kubeconfig --region "$AWS_REGION" --name "$CLUSTER_NAME"
kubectl set image deployment/backend-api backend-api="${ECR_REGISTRY}/${ECR_REPO}:${IMAGE_TAG}"
kubectl rollout status deployment/backend-api --timeout=180s
echo "Backend deployed successfully!"
