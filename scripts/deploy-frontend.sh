#!/bin/bash
set -e

S3_BUCKET=${1:-$S3_BUCKET_NAME}
CF_DIST_ID=${2:-$CLOUDFRONT_DISTRIBUTION_ID}

if [ -z "$S3_BUCKET" ] || [ -z "$CF_DIST_ID" ]; then
  echo "Usage: ./deploy-frontend.sh <S3_BUCKET_NAME> <CLOUDFRONT_DISTRIBUTION_ID>"
  exit 1
fi

cd "$(dirname "$0")/../frontend"
npm ci
npm run build
aws s3 sync dist/ "s3://${S3_BUCKET}" --delete
aws cloudfront create-invalidation --distribution-id "${CF_DIST_ID}" --paths "/*"
echo "Frontend deployed successfully!"
