#!/bin/bash
set -e

echo "Rolling back deployment/backend-api to previous revision..."
kubectl rollout undo deployment/backend-api
kubectl rollout status deployment/backend-api --timeout=180s
echo "Rollback complete!"
